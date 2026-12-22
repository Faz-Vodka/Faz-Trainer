package com.thegwchr.fuzzy;

import android.app.Dialog;
import android.content.Context;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.text.InputType;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import com.d4trainer.plus.LauncherUiTheme;

/**
 * Minimalist, elegant, touch-friendly Custom Aspect Ratio dialog.
 * Supports True Ratio Fit (crisp hardware pillarbox/letterbox, zero distortion)
 * and Full-Screen Stretch mode.
 */
public final class CustomRatioDialog {
    private static final String[] PRESET_LABELS = {
        "Auto", "16:9", "16:10", "21:9", "20:9", "18:9", "4:3", "5:4", "3:2"
    };
    private static final float[][] PRESET_VALUES = {
        {0f, 0f}, {16f, 9f}, {16f, 10f}, {21f, 9f}, {20f, 9f}, {18f, 9f}, {4f, 3f}, {5f, 4f}, {3f, 2f}
    };

    private CustomRatioDialog() {}

    public static void show(final LauncherActivity activity) {
        if (activity == null || activity.isFinishing()) return;
        final CustomRatio current = CustomRatio.load(activity);

        final Dialog dlg = new Dialog(activity);
        dlg.requestWindowFeature(Window.FEATURE_NO_TITLE);
        dlg.setCancelable(true);
        dlg.setCanceledOnTouchOutside(true);

        int pad = LauncherUiTheme.dp(activity, 20f);
        LinearLayout card = new LinearLayout(activity);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setPadding(pad, pad, pad, pad);
        card.setBackground(LauncherUiTheme.cardDrawable(activity, LauncherUiTheme.CARD_BG, LauncherUiTheme.STROKE_SUBTLE, 18f));

        TextView title = new TextView(activity);
        title.setText("CUSTOM RATIO");
        title.setTextColor(LauncherUiTheme.TEXT_PRIMARY);
        title.setTextSize(18f);
        title.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        card.addView(title);

        TextView sub = new TextView(activity);
        sub.setText("Choose a preset or enter a custom width:height ratio (e.g. 16:9).");
        sub.setTextColor(LauncherUiTheme.TEXT_SECONDARY);
        sub.setTextSize(13f);
        sub.setPadding(0, LauncherUiTheme.dp(activity, 4f), 0, LauncherUiTheme.dp(activity, 14f));
        card.addView(sub);

        // Preset 3-column grid
        final float[] selected = new float[]{current.enabled ? current.ratioW : 0f, current.enabled ? current.ratioH : 0f};
        final String[] selectedMode = new String[]{current.mode};
        final TextView[] presetViews = new TextView[PRESET_LABELS.length];

        final EditText edW = makeInput(activity, "16");
        final EditText edH = makeInput(activity, "9");
        if (current.enabled) {
            edW.setText(fmtNum(current.ratioW));
            edH.setText(fmtNum(current.ratioH));
        }
        final TextView errTv = new TextView(activity);
        errTv.setTextColor(LauncherUiTheme.ACCENT_RED);
        errTv.setTextSize(12f);
        errTv.setVisibility(View.GONE);
        errTv.setPadding(0, LauncherUiTheme.dp(activity, 6f), 0, 0);

        final Runnable refreshChips = new Runnable() {
            @Override
            public void run() {
                for (int i = 0; i < presetViews.length; i++) {
                    if (presetViews[i] == null) continue;
                    boolean match = (selected[0] == PRESET_VALUES[i][0] && selected[1] == PRESET_VALUES[i][1]);
                    presetViews[i].setBackground(LauncherUiTheme.cardDrawable(
                            activity,
                            match ? LauncherUiTheme.PILL_BG_ACTIVE : LauncherUiTheme.CARD_SURFACE,
                            match ? LauncherUiTheme.STROKE_ACTIVE : LauncherUiTheme.STROKE_SUBTLE,
                            12f));
                    presetViews[i].setTextColor(match ? LauncherUiTheme.ACCENT : LauncherUiTheme.TEXT_PRIMARY);
                }
            }
        };

        int gap = LauncherUiTheme.dp(activity, 8f);
        for (int r = 0; r < 3; r++) {
            LinearLayout row = new LinearLayout(activity);
            row.setOrientation(LinearLayout.HORIZONTAL);
            LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            rlp.bottomMargin = gap;
            for (int c = 0; c < 3; c++) {
                final int idx = r * 3 + c;
                TextView chip = new TextView(activity);
                chip.setText(PRESET_LABELS[idx]);
                chip.setTextSize(13.5f);
                chip.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
                chip.setGravity(Gravity.CENTER);
                chip.setMinimumHeight(LauncherUiTheme.dp(activity, 44f));
                chip.setClickable(true);
                chip.setOnClickListener(new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        selected[0] = PRESET_VALUES[idx][0];
                        selected[1] = PRESET_VALUES[idx][1];
                        if (idx == 0) {
                            edW.setText("");
                            edH.setText("");
                        } else {
                            edW.setText(fmtNum(selected[0]));
                            edH.setText(fmtNum(selected[1]));
                        }
                        errTv.setVisibility(View.GONE);
                        refreshChips.run();
                    }
                });
                LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
                if (c < 2) clp.rightMargin = gap;
                row.addView(chip, clp);
                presetViews[idx] = chip;
            }
            card.addView(row, rlp);
        }
        refreshChips.run();

        // Custom W : H row
        TextView customLbl = new TextView(activity);
        customLbl.setText("Custom W : H");
        customLbl.setTextColor(LauncherUiTheme.TEXT_SECONDARY);
        customLbl.setTextSize(12.5f);
        customLbl.setPadding(0, LauncherUiTheme.dp(activity, 8f), 0, LauncherUiTheme.dp(activity, 6f));
        card.addView(customLbl);

        LinearLayout inputRow = new LinearLayout(activity);
        inputRow.setOrientation(LinearLayout.HORIZONTAL);
        inputRow.setGravity(Gravity.CENTER_VERTICAL);
        inputRow.addView(edW, new LinearLayout.LayoutParams(0, LauncherUiTheme.dp(activity, 46f), 1f));

        TextView colon = new TextView(activity);
        colon.setText(":");
        colon.setTextColor(LauncherUiTheme.TEXT_PRIMARY);
        colon.setTextSize(18f);
        colon.setGravity(Gravity.CENTER);
        colon.setPadding(LauncherUiTheme.dp(activity, 12f), 0, LauncherUiTheme.dp(activity, 12f), 0);
        inputRow.addView(colon);

        inputRow.addView(edH, new LinearLayout.LayoutParams(0, LauncherUiTheme.dp(activity, 46f), 1f));
        card.addView(inputRow);

        // Display scaling mode selector (Fit True Ratio vs Stretch Full Screen)
        TextView modeLbl = new TextView(activity);
        modeLbl.setText("Display Mode");
        modeLbl.setTextColor(LauncherUiTheme.TEXT_SECONDARY);
        modeLbl.setTextSize(12.5f);
        modeLbl.setPadding(0, LauncherUiTheme.dp(activity, 12f), 0, LauncherUiTheme.dp(activity, 6f));
        card.addView(modeLbl);

        LinearLayout modeRow = new LinearLayout(activity);
        modeRow.setOrientation(LinearLayout.HORIZONTAL);
        final TextView fitBtn = makeModeChip(activity, "Fit (True Ratio)");
        final TextView stretchBtn = makeModeChip(activity, "Stretch (Full)");
        final TextView modeHint = new TextView(activity);
        modeHint.setTextColor(LauncherUiTheme.TEXT_MUTED);
        modeHint.setTextSize(11.5f);
        modeHint.setPadding(0, LauncherUiTheme.dp(activity, 5f), 0, 0);

        final Runnable refreshMode = new Runnable() {
            @Override
            public void run() {
                boolean isStretch = CustomRatio.MODE_STRETCH.equals(selectedMode[0]);
                styleModeChip(activity, fitBtn, !isStretch);
                styleModeChip(activity, stretchBtn, isStretch);
                modeHint.setText(isStretch
                        ? "Fills the whole screen using custom aspect FOV & resolution."
                        : "Centers exact ratio with pure black bars & zero stretch distortion.");
            }
        };
        fitBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                selectedMode[0] = CustomRatio.MODE_FIT;
                refreshMode.run();
            }
        });
        stretchBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                selectedMode[0] = CustomRatio.MODE_STRETCH;
                refreshMode.run();
            }
        });
        LinearLayout.LayoutParams mlp1 = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        mlp1.rightMargin = gap;
        modeRow.addView(fitBtn, mlp1);
        modeRow.addView(stretchBtn, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        card.addView(modeRow);
        card.addView(modeHint);
        refreshMode.run();

        card.addView(errTv);

        // Action pills
        LinearLayout actions = new LinearLayout(activity);
        actions.setOrientation(LinearLayout.HORIZONTAL);
        actions.setGravity(Gravity.END);
        LinearLayout.LayoutParams alp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        alp.topMargin = LauncherUiTheme.dp(activity, 16f);

        TextView resetBtn = LauncherUiTheme.makePillButton(activity, "Auto", false, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                CustomRatio.save(activity, false, 16f, 9f, CustomRatio.MODE_FIT);
                dlg.dismiss();
            }
        });
        LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        blp.rightMargin = gap;
        actions.addView(resetBtn, blp);

        TextView cancelBtn = LauncherUiTheme.makePillButton(activity, "Cancel", false, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                dlg.dismiss();
            }
        });
        actions.addView(cancelBtn, blp);

        TextView applyBtn = LauncherUiTheme.makePillButton(activity, "Apply", true, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                String sw = edW.getText() != null ? edW.getText().toString().trim() : "";
                String sh = edH.getText() != null ? edH.getText().toString().trim() : "";
                if (sw.isEmpty() && sh.isEmpty()) {
                    CustomRatio.save(activity, false, 16f, 9f, selectedMode[0]);
                    dlg.dismiss();
                    return;
                }
                try {
                    float w = Float.parseFloat(sw);
                    float h = Float.parseFloat(sh);
                    float r = w / h;
                    if (w <= 0f || h <= 0f || r < 0.5f || r > 4.5f) {
                        errTv.setText("Invalid ratio (use positive numbers like 16:9)");
                        errTv.setVisibility(View.VISIBLE);
                        return;
                    }
                    CustomRatio.save(activity, true, w, h, selectedMode[0]);
                    dlg.dismiss();
                } catch (Throwable ex) {
                    errTv.setText("Invalid ratio (use positive numbers like 16:9)");
                    errTv.setVisibility(View.VISIBLE);
                }
            }
        });
        actions.addView(applyBtn);
        card.addView(actions, alp);

        ScrollView sc = new ScrollView(activity);
        sc.addView(card);
        dlg.setContentView(sc);

        Window win = dlg.getWindow();
        if (win != null) {
            win.setBackgroundDrawable(new ColorDrawable(0x00000000));
            int maxW = LauncherUiTheme.dp(activity, 430f);
            int screenW = activity.getResources().getDisplayMetrics().widthPixels - LauncherUiTheme.dp(activity, 32f);
            win.setLayout(Math.min(maxW, Math.max(300, screenW)), ViewGroup.LayoutParams.WRAP_CONTENT);
        }
        dlg.show();
    }

    private static TextView makeModeChip(Context ctx, String label) {
        TextView tv = new TextView(ctx);
        tv.setText(label);
        tv.setTextSize(13f);
        tv.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        tv.setGravity(Gravity.CENTER);
        tv.setMinimumHeight(LauncherUiTheme.dp(ctx, 42f));
        tv.setClickable(true);
        return tv;
    }

    private static void styleModeChip(Context ctx, TextView tv, boolean active) {
        tv.setBackground(LauncherUiTheme.cardDrawable(
                ctx,
                active ? LauncherUiTheme.PILL_BG_ACTIVE : LauncherUiTheme.CARD_SURFACE,
                active ? LauncherUiTheme.STROKE_ACTIVE : LauncherUiTheme.STROKE_SUBTLE,
                12f));
        tv.setTextColor(active ? LauncherUiTheme.ACCENT : LauncherUiTheme.TEXT_PRIMARY);
    }

    private static EditText makeInput(Context ctx, String hint) {
        EditText ed = new EditText(ctx);
        ed.setHint(hint);
        ed.setSingleLine(true);
        ed.setGravity(Gravity.CENTER);
        ed.setInputType(InputType.TYPE_CLASS_NUMBER | InputType.TYPE_NUMBER_FLAG_DECIMAL);
        ed.setTextColor(LauncherUiTheme.TEXT_PRIMARY);
        ed.setHintTextColor(LauncherUiTheme.TEXT_MUTED);
        ed.setTextSize(15f);
        ed.setBackground(LauncherUiTheme.cardDrawable(ctx, LauncherUiTheme.CARD_SURFACE, LauncherUiTheme.STROKE_SUBTLE, 10f));
        return ed;
    }

    private static String fmtNum(float v) {
        return (v == Math.floor(v)) ? String.valueOf((int) v) : String.valueOf(v);
    }
}
