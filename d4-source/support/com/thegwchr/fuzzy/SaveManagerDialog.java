package com.thegwchr.fuzzy;

import android.app.Dialog;
import android.content.Intent;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Environment;
import android.os.Handler;
import android.os.Looper;
import android.provider.Settings;
import android.text.InputType;
import android.text.TextUtils;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import com.d4trainer.plus.D4TLocale;
import com.d4trainer.plus.LauncherUiTheme;
import java.io.File;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.ThreadFactory;

/**
 * Minimalist, elegant, touch-friendly Save Manager overlay inside Launcher Settings -> Mods.
 * Displays real-time GTA V binary save progress, lets users select any save to load,
 * switch save folders, start a new game (with automatic safe backup), and restore backups.
 * All file I/O runs serialized on a single daemon worker thread for 100% jank-free UI responsiveness.
 */
public final class SaveManagerDialog {
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final ExecutorService IO_EXEC = createIoExec();

    private static ExecutorService createIoExec() {
        java.util.concurrent.ThreadPoolExecutor ex = new java.util.concurrent.ThreadPoolExecutor(
                1, 1, 30L, java.util.concurrent.TimeUnit.SECONDS,
                new java.util.concurrent.LinkedBlockingQueue<Runnable>(), new ThreadFactory() {
            @Override
            public Thread newThread(Runnable r) {
                Thread t = new Thread(r, "d4-save-io");
                t.setDaemon(true);
                return t;
            }
        });
        ex.allowCoreThreadTimeOut(true);
        return ex;
    }

    private SaveManagerDialog() {}

    private static boolean isActivityAlive(LauncherActivity activity) {
        return activity != null && !activity.isFinishing() && !activity.isDestroyed();
    }

    private static void setBusy(View v, boolean busy) {
        if (v == null) return;
        v.setEnabled(!busy);
        v.setAlpha(busy ? 0.55f : 1.0f);
    }

    public static void show(final LauncherActivity activity) {
        if (activity == null || activity.isFinishing()) return;

        final Dialog dlg = new Dialog(activity);
        dlg.requestWindowFeature(Window.FEATURE_NO_TITLE);
        dlg.setCancelable(true);
        dlg.setCanceledOnTouchOutside(true);

        int pad = LauncherUiTheme.dp(activity, 18f);
        final LinearLayout root = new LinearLayout(activity);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setPadding(pad, pad, pad, pad);
        root.setBackground(LauncherUiTheme.cardDrawable(activity, LauncherUiTheme.CARD_BG, LauncherUiTheme.STROKE_SUBTLE, 18f));

        // Header bar
        LinearLayout header = new LinearLayout(activity);
        header.setOrientation(LinearLayout.HORIZONTAL);
        header.setGravity(Gravity.CENTER_VERTICAL);

        LinearLayout titleCol = new LinearLayout(activity);
        titleCol.setOrientation(LinearLayout.VERTICAL);
        TextView title = new TextView(activity);
        title.setText("SAVE MANAGER");
        title.setTextColor(LauncherUiTheme.TEXT_PRIMARY);
        title.setTextSize(18f);
        title.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        titleCol.addView(title);

        final TextView pathTv = new TextView(activity);
        pathTv.setTextColor(LauncherUiTheme.TEXT_SECONDARY);
        pathTv.setTextSize(11.5f);
        pathTv.setSingleLine(true);
        pathTv.setEllipsize(TextUtils.TruncateAt.MIDDLE);
        titleCol.addView(pathTv);

        header.addView(titleCol, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        TextView closeBtn = LauncherUiTheme.makePillButton(activity, "Close", false, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                dlg.dismiss();
            }
        });
        header.addView(closeBtn);
        root.addView(header);

        // Action toolbars (Normal mode vs Backup Multi-Select mode)
        final LinearLayout listContainer = new LinearLayout(activity);
        listContainer.setOrientation(LinearLayout.VERTICAL);

        final boolean[] backupSelectMode = new boolean[]{false};
        final LinkedHashSet<String> selectedPaths = new LinkedHashSet<>();
        final List<SaveManager.SaveSlotInfo> currentSaves = new ArrayList<>();
        final int[] loadGen = new int[]{0};
        final Runnable[] renderSavesRef = new Runnable[1];
        final Runnable[] refreshRef = new Runnable[1];
        final Runnable[] updateSelectBarRef = new Runnable[1];

        int gap = LauncherUiTheme.dp(activity, 8f);
        LinearLayout.LayoutParams barLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        barLp.topMargin = LauncherUiTheme.dp(activity, 12f);
        barLp.bottomMargin = LauncherUiTheme.dp(activity, 12f);

        final LinearLayout normalBar = new LinearLayout(activity);
        normalBar.setOrientation(LinearLayout.HORIZONTAL);

        final LinearLayout selectBar = new LinearLayout(activity);
        selectBar.setOrientation(LinearLayout.HORIZONTAL);
        selectBar.setGravity(Gravity.CENTER_VERTICAL);
        selectBar.setVisibility(View.GONE);

        TextView folderBtn = makeToolbarPill(activity, "Change Folder", false, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                showFolderPicker(activity, refreshRef[0]);
            }
        });
        LinearLayout.LayoutParams btnLp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        btnLp.rightMargin = gap;
        normalBar.addView(folderBtn, btnLp);

        TextView backupNowBtn = makeToolbarPill(activity, "Backup Now", false, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                if (currentSaves.isEmpty()) {
                    Toast.makeText(activity, "No save files to back up in this folder.", Toast.LENGTH_SHORT).show();
                    return;
                }
                selectedPaths.clear();
                backupSelectMode[0] = true;
                normalBar.setVisibility(View.GONE);
                selectBar.setVisibility(View.VISIBLE);
                renderSavesRef[0].run();
            }
        });
        normalBar.addView(backupNowBtn, btnLp);

        TextView restoreBtn = makeToolbarPill(activity, "Restore Backup", false, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                showRestoreDialog(activity, refreshRef[0]);
            }
        });
        normalBar.addView(restoreBtn, btnLp);

        TextView newGameBtn = makeToolbarPill(activity, "Start New Game", true, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                confirmStartNewGame(activity, refreshRef[0]);
            }
        });
        normalBar.addView(newGameBtn, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        root.addView(normalBar, barLp);

        // Multi-Select Backup Bar (shown only while choosing saves to back up)
        final TextView selectAllBtn = makeToolbarPill(activity, "Select All", false, null);
        LinearLayout.LayoutParams salp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        salp.rightMargin = gap;
        selectBar.addView(selectAllBtn, salp);

        final TextView selectHintTv = new TextView(activity);
        selectHintTv.setTextColor(LauncherUiTheme.TEXT_SECONDARY);
        selectHintTv.setTextSize(12.5f);
        selectHintTv.setTypeface(LauncherUiTheme.uiFont(true));
        selectHintTv.setSingleLine(true);
        selectHintTv.setEllipsize(TextUtils.TruncateAt.END);
        selectBar.addView(selectHintTv, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        TextView cancelSelBtn = makeToolbarPill(activity, "Cancel", false, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                selectedPaths.clear();
                backupSelectMode[0] = false;
                selectBar.setVisibility(View.GONE);
                normalBar.setVisibility(View.VISIBLE);
                renderSavesRef[0].run();
            }
        });
        LinearLayout.LayoutParams cslp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        cslp.leftMargin = gap;
        cslp.rightMargin = gap;
        selectBar.addView(cancelSelBtn, cslp);

        final TextView confirmBackupBtn = makeToolbarPill(activity, "Confirm", true, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                if (selectedPaths.isEmpty()) {
                    Toast.makeText(activity, "Select at least 1 save file first.", Toast.LENGTH_SHORT).show();
                    return;
                }
                final List<File> chosen = new ArrayList<>();
                for (SaveManager.SaveSlotInfo info : currentSaves) {
                    if (selectedPaths.contains(info.file.getAbsolutePath())) {
                        chosen.add(info.file);
                    }
                }
                final View btnRef = v;
                setBusy(btnRef, true);
                IO_EXEC.execute(new Runnable() {
                    @Override
                    public void run() {
                        final File b = SaveManager.createSelectedBackup(activity, chosen);
                        MAIN.post(new Runnable() {
                            @Override
                            public void run() {
                                setBusy(btnRef, false);
                                if (!isActivityAlive(activity)) return;
                                selectedPaths.clear();
                                backupSelectMode[0] = false;
                                selectBar.setVisibility(View.GONE);
                                normalBar.setVisibility(View.VISIBLE);
                                refreshRef[0].run();
                                if (b != null) {
                                    Toast.makeText(activity, "Backed up " + chosen.size()
                                            + (chosen.size() == 1 ? " save: " : " saves: ") + b.getName(), Toast.LENGTH_SHORT).show();
                                } else {
                                    Toast.makeText(activity, "Failed to create backup.", Toast.LENGTH_SHORT).show();
                                }
                            }
                        });
                    }
                });
            }
        });
        selectBar.addView(confirmBackupBtn, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        root.addView(selectBar, barLp);

        updateSelectBarRef[0] = new Runnable() {
            @Override
            public void run() {
                int sel = selectedPaths.size();
                int tot = currentSaves.size();
                boolean allSelected = tot > 0 && sel >= tot;
                selectAllBtn.setText(allSelected ? "Clear All" : "Select All");
                selectHintTv.setText(sel == 0
                        ? "Tap saves to select for backup"
                        : (sel + " of " + tot + " selected"));
                confirmBackupBtn.setText(sel > 0 ? ("Confirm (" + sel + ")") : "Confirm");
                if (sel > 0) {
                    confirmBackupBtn.setTextColor(0xFF080C12);
                    confirmBackupBtn.setBackground(LauncherUiTheme.pillDrawable(
                            activity, LauncherUiTheme.ACCENT, 0xFF7EC0FF, 0x00000000, 22f));
                } else {
                    confirmBackupBtn.setTextColor(LauncherUiTheme.TEXT_MUTED);
                    confirmBackupBtn.setBackground(LauncherUiTheme.pillDrawable(
                            activity, LauncherUiTheme.CARD_SURFACE, LauncherUiTheme.PILL_BG_PRESSED,
                            LauncherUiTheme.STROKE_SUBTLE, 22f));
                }
            }
        };

        selectAllBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                boolean allSelected = !currentSaves.isEmpty() && selectedPaths.size() >= currentSaves.size();
                selectedPaths.clear();
                if (!allSelected) {
                    for (SaveManager.SaveSlotInfo info : currentSaves) {
                        selectedPaths.add(info.file.getAbsolutePath());
                    }
                }
                renderSavesRef[0].run();
            }
        });

        root.addView(LauncherUiTheme.makeDivider(activity));

        ScrollView scroll = new ScrollView(activity);
        scroll.setPadding(0, LauncherUiTheme.dp(activity, 10f), 0, 0);
        scroll.addView(listContainer);
        LinearLayout.LayoutParams scLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f);
        root.addView(scroll, scLp);

        final SimpleDateFormat df = new SimpleDateFormat("yyyy-MM-dd  HH:mm", Locale.US);

        renderSavesRef[0] = new Runnable() {
            @Override
            public void run() {
                listContainer.removeAllViews();
                if (currentSaves.isEmpty()) {
                    if (backupSelectMode[0]) {
                        backupSelectMode[0] = false;
                        selectedPaths.clear();
                        selectBar.setVisibility(View.GONE);
                        normalBar.setVisibility(View.VISIBLE);
                    }
                    LinearLayout empty = new LinearLayout(activity);
                    empty.setOrientation(LinearLayout.VERTICAL);
                    empty.setGravity(Gravity.CENTER);
                    int ep = LauncherUiTheme.dp(activity, 28f);
                    empty.setPadding(ep, ep, ep, ep);
                    empty.setBackground(LauncherUiTheme.cardDrawable(activity, LauncherUiTheme.CARD_SURFACE, LauncherUiTheme.STROKE_SUBTLE, 14f));
                    TextView t1 = new TextView(activity);
                    t1.setText("No save files found in this folder.");
                    t1.setTextColor(LauncherUiTheme.TEXT_PRIMARY);
                    t1.setTextSize(15f);
                    t1.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
                    empty.addView(t1);
                    TextView t2 = new TextView(activity);
                    t2.setText("Start a new game or switch to a folder containing SGTA5 save files.");
                    t2.setTextColor(LauncherUiTheme.TEXT_SECONDARY);
                    t2.setTextSize(12.5f);
                    t2.setPadding(0, LauncherUiTheme.dp(activity, 6f), 0, 0);
                    empty.addView(t2);
                    listContainer.addView(empty);
                    return;
                }

                if (backupSelectMode[0]) {
                    updateSelectBarRef[0].run();
                }

                for (final SaveManager.SaveSlotInfo info : currentSaves) {
                    listContainer.addView(buildSaveCard(
                            activity, info, df, backupSelectMode[0], selectedPaths,
                            updateSelectBarRef[0], refreshRef[0]));
                }
            }
        };

        refreshRef[0] = new Runnable() {
            @Override
            public void run() {
                final int myGen = ++loadGen[0];
                IO_EXEC.execute(new Runnable() {
                    @Override
                    public void run() {
                        final File dir = SaveManager.getActiveSaveDir(activity);
                        final String tag = SaveManager.isUsingCustomDir(activity) ? "[Custom] " : "[Default] ";
                        final List<SaveManager.SaveSlotInfo> saves = SaveManager.scanSaves(activity);
                        MAIN.post(new Runnable() {
                            @Override
                            public void run() {
                                if (!isActivityAlive(activity) || !dlg.isShowing() || myGen != loadGen[0]) return;
                                pathTv.setText(tag + (dir != null ? dir.getAbsolutePath() : ""));
                                currentSaves.clear();
                                currentSaves.addAll(saves);
                                renderSavesRef[0].run();
                            }
                        });
                    }
                });
            }
        };

        dlg.setContentView(root);
        Window win = dlg.getWindow();
        if (win != null) {
            win.setBackgroundDrawable(new ColorDrawable(0x00000000));
            int sw = activity.getResources().getDisplayMetrics().widthPixels;
            int sh = activity.getResources().getDisplayMetrics().heightPixels;
            int w = Math.min(LauncherUiTheme.dp(activity, 680f), sw - LauncherUiTheme.dp(activity, 28f));
            int h = Math.min(LauncherUiTheme.dp(activity, 460f), sh - LauncherUiTheme.dp(activity, 24f));
            win.setLayout(w, h);
        }
        dlg.show();
        refreshRef[0].run();
    }

    private static void paintCheckbox(LauncherActivity activity, TextView box, boolean checked) {
        if (checked) {
            box.setText("\u2713");
            box.setTextColor(0xFF080C12);
            box.setBackground(LauncherUiTheme.cardDrawable(activity, LauncherUiTheme.ACCENT, LauncherUiTheme.ACCENT, 8f));
        } else {
            box.setText("");
            box.setBackground(LauncherUiTheme.cardDrawable(activity, 0x55101622, 0x66FFFFFF, 8f));
        }
    }

    private static View buildSaveCard(
            final LauncherActivity activity,
            final SaveManager.SaveSlotInfo info,
            SimpleDateFormat df,
            final boolean selectMode,
            final LinkedHashSet<String> selectedPaths,
            final Runnable onSelectionChanged,
            final Runnable onRefresh) {
        final String pathKey = info.file.getAbsolutePath();
        boolean isChecked = selectMode && selectedPaths.contains(pathKey);
        boolean highlighted = selectMode ? isChecked : info.isNextToLoad;

        int pad = LauncherUiTheme.dp(activity, 14f);
        final LinearLayout card = new LinearLayout(activity);
        card.setOrientation(LinearLayout.HORIZONTAL);
        card.setGravity(Gravity.CENTER_VERTICAL);
        card.setPadding(pad, pad, pad, pad);
        card.setBackground(LauncherUiTheme.cardDrawable(
                activity,
                highlighted ? LauncherUiTheme.PILL_BG_ACTIVE : LauncherUiTheme.CARD_SURFACE,
                highlighted ? LauncherUiTheme.STROKE_ACTIVE : LauncherUiTheme.STROKE_SUBTLE,
                14f));
        LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        clp.bottomMargin = LauncherUiTheme.dp(activity, 10f);
        card.setLayoutParams(clp);

        // Left checkbox in Backup Multi-Select Mode
        if (selectMode) {
            int cbSize = LauncherUiTheme.dp(activity, 26f);
            final TextView checkBox = new TextView(activity);
            checkBox.setGravity(Gravity.CENTER);
            checkBox.setTextSize(15f);
            checkBox.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
            checkBox.setIncludeFontPadding(false);
            paintCheckbox(activity, checkBox, isChecked);

            LinearLayout.LayoutParams cblp = new LinearLayout.LayoutParams(cbSize, cbSize);
            cblp.rightMargin = LauncherUiTheme.dp(activity, 14f);
            card.addView(checkBox, cblp);

            View.OnClickListener toggleListener = new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    boolean nowChecked;
                    if (selectedPaths.contains(pathKey)) {
                        selectedPaths.remove(pathKey);
                        nowChecked = false;
                    } else {
                        selectedPaths.add(pathKey);
                        nowChecked = true;
                    }
                    paintCheckbox(activity, checkBox, nowChecked);
                    card.setBackground(LauncherUiTheme.cardDrawable(
                            activity,
                            nowChecked ? LauncherUiTheme.PILL_BG_ACTIVE : LauncherUiTheme.CARD_SURFACE,
                            nowChecked ? LauncherUiTheme.STROKE_ACTIVE : LauncherUiTheme.STROKE_SUBTLE,
                            14f));
                    if (onSelectionChanged != null) onSelectionChanged.run();
                }
            };
            card.setClickable(true);
            card.setFocusable(true);
            card.setOnClickListener(toggleListener);
            checkBox.setOnClickListener(toggleListener);
        }

        LinearLayout contentCol = new LinearLayout(activity);
        contentCol.setOrientation(LinearLayout.VERTICAL);

        // Top row: Mission Title + Active/Slot Badge
        LinearLayout top = new LinearLayout(activity);
        top.setOrientation(LinearLayout.HORIZONTAL);
        top.setGravity(Gravity.CENTER_VERTICAL);

        TextView missionTv = new TextView(activity);
        missionTv.setText(info.missionName);
        missionTv.setTextColor(LauncherUiTheme.TEXT_PRIMARY);
        missionTv.setTextSize(15f);
        missionTv.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        missionTv.setSingleLine(true);
        missionTv.setEllipsize(TextUtils.TruncateAt.END);
        top.addView(missionTv, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        String badgeText = info.isNextToLoad
                ? "ACTIVE / NEXT TO LOAD"
                : (info.isAutosave ? "AUTOSAVE" : ("Slot " + info.slotIndex));
        TextView badge = new TextView(activity);
        badge.setText(badgeText);
        badge.setTextSize(10.5f);
        badge.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        badge.setTextColor(info.isNextToLoad ? 0xFF0A0E14 : LauncherUiTheme.TEXT_SECONDARY);
        int bpH = LauncherUiTheme.dp(activity, 10f);
        int bpV = LauncherUiTheme.dp(activity, 4f);
        badge.setPadding(bpH, bpV, bpH, bpV);
        badge.setBackground(LauncherUiTheme.cardDrawable(
                activity,
                info.isNextToLoad ? LauncherUiTheme.ACCENT_GREEN : 0x33FFFFFF,
                0x00000000, 10f));
        top.addView(badge);
        contentCol.addView(top);

        // Metadata row: filename, date, size, integrity
        TextView meta = new TextView(activity);
        String kb = String.format(Locale.US, "%.1f KB", info.fileSize / 1024f);
        String integrity = info.checksumValid ? "Verified" : "Checksum Warning";
        meta.setText(info.fileName + "  ·  " + df.format(new Date(info.lastModified)) + "  ·  " + kb + "  ·  " + integrity);
        meta.setTextColor(info.checksumValid ? LauncherUiTheme.TEXT_SECONDARY : LauncherUiTheme.ACCENT_AMBER);
        meta.setTextSize(11.5f);
        meta.setPadding(0, LauncherUiTheme.dp(activity, 4f), 0, LauncherUiTheme.dp(activity, info.progressPercent >= 0f ? 8f : (selectMode ? 0f : 8f)));
        contentCol.addView(meta);

        // Real-time progress bar (parsed from SGTA5 UTF-16LE header)
        if (info.progressPercent >= 0f) {
            LinearLayout progRow = new LinearLayout(activity);
            progRow.setOrientation(LinearLayout.HORIZONTAL);
            progRow.setGravity(Gravity.CENTER_VERTICAL);

            FrameLayout track = new FrameLayout(activity);
            int barH = LauncherUiTheme.dp(activity, 7f);
            GradientDrawable trackBg = new GradientDrawable();
            trackBg.setColor(0x28FFFFFF);
            trackBg.setCornerRadius(barH / 2f);
            track.setBackground(trackBg);

            View fill = new View(activity);
            GradientDrawable fillBg = new GradientDrawable();
            fillBg.setColor(info.isNextToLoad ? LauncherUiTheme.ACCENT_GREEN : LauncherUiTheme.ACCENT);
            fillBg.setCornerRadius(barH / 2f);
            fill.setBackground(fillBg);

            float frac = Math.max(0.02f, Math.min(1f, info.progressPercent / 100f));
            LinearLayout barSplit = new LinearLayout(activity);
            barSplit.setOrientation(LinearLayout.HORIZONTAL);
            barSplit.addView(fill, new LinearLayout.LayoutParams(0, barH, frac));
            View spacer = new View(activity);
            barSplit.addView(spacer, new LinearLayout.LayoutParams(0, barH, Math.max(0.001f, 1f - frac)));
            track.addView(barSplit, new FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, barH));

            progRow.addView(track, new LinearLayout.LayoutParams(0, barH, 1f));

            TextView pctTv = new TextView(activity);
            pctTv.setText(String.format(Locale.US, "%.1f%%", info.progressPercent));
            pctTv.setTextColor(LauncherUiTheme.TEXT_PRIMARY);
            pctTv.setTextSize(12.5f);
            pctTv.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
            pctTv.setPadding(LauncherUiTheme.dp(activity, 10f), 0, 0, 0);
            progRow.addView(pctTv);

            LinearLayout.LayoutParams plp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            if (!selectMode) {
                plp.bottomMargin = LauncherUiTheme.dp(activity, 10f);
            }
            contentCol.addView(progRow, plp);
        }

        // Card action buttons (hidden during multi-select backup mode)
        if (!selectMode) {
            LinearLayout actions = new LinearLayout(activity);
            actions.setOrientation(LinearLayout.HORIZONTAL);
            actions.setGravity(Gravity.END);

            TextView delBtn = LauncherUiTheme.makePillButton(activity, "Delete", false, new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    confirmDeleteSave(activity, info, onRefresh);
                }
            });
            LinearLayout.LayoutParams dlp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            dlp.rightMargin = LauncherUiTheme.dp(activity, 8f);
            actions.addView(delBtn, dlp);

            TextView loadBtn = LauncherUiTheme.makePillButton(activity, "Load This Save", !info.isNextToLoad, new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    final View btnRef = v;
                    setBusy(btnRef, true);
                    IO_EXEC.execute(new Runnable() {
                        @Override
                        public void run() {
                            final boolean ok = SaveManager.selectSaveToLoad(activity, info.file);
                            MAIN.post(new Runnable() {
                                @Override
                                public void run() {
                                    setBusy(btnRef, false);
                                    if (!isActivityAlive(activity)) return;
                                    if (ok) {
                                        Toast.makeText(activity, "Selected save will load on next launch.", Toast.LENGTH_SHORT).show();
                                        onRefresh.run();
                                    } else {
                                        Toast.makeText(activity, "Cannot update save timestamp (folder not writable).", Toast.LENGTH_LONG).show();
                                    }
                                }
                            });
                        }
                    });
                }
            });
            actions.addView(loadBtn);
            contentCol.addView(actions);
        }

        card.addView(contentCol, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        return card;
    }

    private static Dialog createLauncherModal(LauncherActivity activity, LinearLayout card, int maxWidthDp, int maxHeightDp) {
        final Dialog dlg = new Dialog(activity);
        dlg.requestWindowFeature(Window.FEATURE_NO_TITLE);
        dlg.setCancelable(true);
        dlg.setCanceledOnTouchOutside(true);

        ScrollView scrollWrap = new ScrollView(activity);
        scrollWrap.setFillViewport(true);
        scrollWrap.addView(card, new ViewGroup.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        dlg.setContentView(scrollWrap);

        Window win = dlg.getWindow();
        if (win != null) {
            win.setBackgroundDrawable(new ColorDrawable(0x00000000));
            win.setSoftInputMode(WindowManager.LayoutParams.SOFT_INPUT_ADJUST_RESIZE);
            int sw = activity.getResources().getDisplayMetrics().widthPixels;
            int sh = activity.getResources().getDisplayMetrics().heightPixels;
            int w = Math.min(LauncherUiTheme.dp(activity, maxWidthDp), sw - LauncherUiTheme.dp(activity, 28f));
            int h = maxHeightDp > 0
                    ? Math.min(LauncherUiTheme.dp(activity, maxHeightDp), sh - LauncherUiTheme.dp(activity, 24f))
                    : ViewGroup.LayoutParams.WRAP_CONTENT;
            win.setLayout(w, h);
        }
        return dlg;
    }

    private static LinearLayout makeCardShell(LauncherActivity activity) {
        int pad = LauncherUiTheme.dp(activity, 20f);
        LinearLayout card = new LinearLayout(activity);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setPadding(pad, pad, pad, pad);
        card.setBackground(LauncherUiTheme.cardDrawable(activity, LauncherUiTheme.CARD_BG, LauncherUiTheme.STROKE_SUBTLE, 18f));
        return card;
    }

    private static TextView makeSectionLabel(LauncherActivity activity, String text) {
        TextView tv = new TextView(activity);
        tv.setText(text);
        tv.setTextColor(LauncherUiTheme.TEXT_MUTED);
        tv.setTextSize(10.5f);
        tv.setLetterSpacing(0.10f);
        tv.setTypeface(LauncherUiTheme.uiFont(true));
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.topMargin = LauncherUiTheme.dp(activity, 12f);
        lp.bottomMargin = LauncherUiTheme.dp(activity, 6f);
        tv.setLayoutParams(lp);
        return tv;
    }

    private static View makePresetFolderCard(LauncherActivity activity, String label, String path, boolean active, View.OnClickListener onClick) {
        int padH = LauncherUiTheme.dp(activity, 14f);
        int padV = LauncherUiTheme.dp(activity, 11f);
        LinearLayout box = new LinearLayout(activity);
        box.setOrientation(LinearLayout.HORIZONTAL);
        box.setGravity(Gravity.CENTER_VERTICAL);
        box.setPadding(padH, padV, padH, padV);
        box.setClickable(true);
        box.setFocusable(true);
        box.setBackground(LauncherUiTheme.pillDrawable(
                activity,
                active ? LauncherUiTheme.PILL_BG_ACTIVE : LauncherUiTheme.CARD_SURFACE,
                LauncherUiTheme.PILL_BG_PRESSED,
                active ? LauncherUiTheme.STROKE_ACTIVE : LauncherUiTheme.STROKE_SUBTLE,
                14f));
        box.setOnClickListener(onClick);

        LinearLayout col = new LinearLayout(activity);
        col.setOrientation(LinearLayout.VERTICAL);

        TextView titleTv = new TextView(activity);
        titleTv.setText(label);
        titleTv.setTextColor(active ? LauncherUiTheme.ACCENT_SOFT : LauncherUiTheme.TEXT_PRIMARY);
        titleTv.setTextSize(13.5f);
        titleTv.setTypeface(LauncherUiTheme.uiFont(true));
        titleTv.setSingleLine(true);
        col.addView(titleTv);

        TextView pathTv = new TextView(activity);
        pathTv.setText(path);
        pathTv.setTextColor(LauncherUiTheme.TEXT_SECONDARY);
        pathTv.setTextSize(11f);
        pathTv.setTypeface(LauncherUiTheme.uiFont(false));
        pathTv.setSingleLine(true);
        pathTv.setEllipsize(TextUtils.TruncateAt.MIDDLE);
        pathTv.setPadding(0, LauncherUiTheme.dp(activity, 2f), 0, 0);
        col.addView(pathTv);

        box.addView(col, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        if (active) {
            TextView badge = new TextView(activity);
            badge.setText("ACTIVE");
            badge.setTextSize(10f);
            badge.setTypeface(LauncherUiTheme.uiFont(true));
            badge.setTextColor(0xFF0A0E14);
            badge.setPadding(LauncherUiTheme.dp(activity, 9f), LauncherUiTheme.dp(activity, 3.5f),
                    LauncherUiTheme.dp(activity, 9f), LauncherUiTheme.dp(activity, 3.5f));
            badge.setBackground(LauncherUiTheme.cardDrawable(activity, LauncherUiTheme.ACCENT_GREEN, 0x00000000, 10f));
            LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            blp.leftMargin = LauncherUiTheme.dp(activity, 10f);
            box.addView(badge, blp);
        }

        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.bottomMargin = LauncherUiTheme.dp(activity, 8f);
        box.setLayoutParams(lp);
        return box;
    }

    private static void showFolderPicker(final LauncherActivity activity, final Runnable onRefresh) {
        final File cur = SaveManager.getActiveSaveDir(activity);
        final File defDir = SaveManager.getDefaultSaveDir(activity);
        final File sdDownloads = new File(Environment.getExternalStorageDirectory(), "Download/GTAV_Saves");
        final String curPath = cur != null ? cur.getAbsolutePath() : "";
        final String defPath = defDir != null ? defDir.getAbsolutePath() : "";
        final String dlPath = sdDownloads.getAbsolutePath();
        final boolean isDefActive = (cur == null || defDir == null || curPath.equalsIgnoreCase(defPath));
        final boolean isDlActive = !isDefActive && curPath.equalsIgnoreCase(dlPath);

        LinearLayout card = makeCardShell(activity);
        final Dialog dlg = createLauncherModal(activity, card, 560, 0);

        final TextView errTv = new TextView(activity);
        errTv.setTextColor(LauncherUiTheme.ACCENT_RED);
        errTv.setTextSize(11.5f);
        errTv.setVisibility(View.GONE);
        errTv.setPadding(0, LauncherUiTheme.dp(activity, 6f), 0, 0);

        // Header
        LinearLayout header = new LinearLayout(activity);
        header.setOrientation(LinearLayout.HORIZONTAL);
        header.setGravity(Gravity.CENTER_VERTICAL);

        LinearLayout titleCol = new LinearLayout(activity);
        titleCol.setOrientation(LinearLayout.VERTICAL);

        TextView title = new TextView(activity);
        title.setText("SAVE FOLDER");
        title.setTextColor(LauncherUiTheme.TEXT_PRIMARY);
        title.setTextSize(17.5f);
        title.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        titleCol.addView(title);

        TextView sub = new TextView(activity);
        sub.setText("Choose a quick location or enter a custom save directory path.");
        sub.setTextColor(LauncherUiTheme.TEXT_SECONDARY);
        sub.setTextSize(12f);
        sub.setPadding(0, LauncherUiTheme.dp(activity, 3f), 0, 0);
        titleCol.addView(sub);

        header.addView(titleCol, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        TextView closeBtn = LauncherUiTheme.makePillButton(activity, "Close", false, new View.OnClickListener() {
            @Override public void onClick(View v) { dlg.dismiss(); }
        });
        header.addView(closeBtn);
        LinearLayout.LayoutParams hlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        hlp.bottomMargin = LauncherUiTheme.dp(activity, 12f);
        card.addView(header, hlp);

        card.addView(LauncherUiTheme.makeDivider(activity));

        // Quick preset folder cards
        card.addView(makeSectionLabel(activity, "QUICK LOCATIONS"));

        card.addView(makePresetFolderCard(activity, "Default App Folder", defPath, isDefActive, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                final View btnRef = v;
                setBusy(btnRef, true);
                IO_EXEC.execute(new Runnable() {
                    @Override
                    public void run() {
                        SaveManager.resetToDefaultDir(activity);
                        MAIN.post(new Runnable() {
                            @Override
                            public void run() {
                                setBusy(btnRef, false);
                                if (!isActivityAlive(activity)) return;
                                Toast.makeText(activity, "Switched to Default save folder.", Toast.LENGTH_SHORT).show();
                                onRefresh.run();
                                if (dlg.isShowing()) dlg.dismiss();
                            }
                        });
                    }
                });
            }
        }));

        card.addView(makePresetFolderCard(activity, "Download / GTAV_Saves", dlPath, isDlActive, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                applySaveFolderSelection(
                        activity, dlPath, "Switched to Download/GTAV_Saves.", errTv, dlg, v, onRefresh);
            }
        }));

        // Custom folder input
        card.addView(makeSectionLabel(activity, "CUSTOM FOLDER PATH"));

        final EditText input = new EditText(activity);
        input.setText(curPath);
        input.setHint("/storage/emulated/0/Download/GTAV_Saves");
        input.setSingleLine(true);
        input.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_NO_SUGGESTIONS);
        LauncherUiTheme.styleDialogEditText(input);
        card.addView(input, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        card.addView(errTv);

        // Footer actions
        LinearLayout actions = new LinearLayout(activity);
        actions.setOrientation(LinearLayout.HORIZONTAL);
        actions.setGravity(Gravity.END);
        LinearLayout.LayoutParams alp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        alp.topMargin = LauncherUiTheme.dp(activity, 16f);

        TextView cancelBtn = LauncherUiTheme.makePillButton(activity, "Cancel", false, new View.OnClickListener() {
            @Override public void onClick(View v) { dlg.dismiss(); }
        });
        LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        clp.rightMargin = LauncherUiTheme.dp(activity, 8f);
        actions.addView(cancelBtn, clp);

        TextView applyBtn = LauncherUiTheme.makePillButton(activity, "Apply Folder", true, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                final String p = input.getText() != null ? input.getText().toString().trim() : "";
                applySaveFolderSelection(activity, p, null, errTv, dlg, v, onRefresh);
            }
        });
        actions.addView(applyBtn);
        card.addView(actions, alp);

        dlg.show();
    }

    private static void applySaveFolderSelection(
            final LauncherActivity activity,
            final String path,
            final String successToast,
            final TextView errTv,
            final Dialog pickerDlg,
            final View btnRef,
            final Runnable onRefresh) {
        if (errTv != null) {
            errTv.setVisibility(View.GONE);
        }
        setBusy(btnRef, true);
        IO_EXEC.execute(new Runnable() {
            @Override
            public void run() {
                final int status = SaveManager.setCustomSaveDirWithStatus(activity, path);
                MAIN.post(new Runnable() {
                    @Override
                    public void run() {
                        setBusy(btnRef, false);
                        if (!isActivityAlive(activity)) return;
                        if (status == SaveManager.DIR_OK) {
                            if (successToast != null && !successToast.isEmpty()) {
                                Toast.makeText(activity, successToast, Toast.LENGTH_SHORT).show();
                            }
                            if (onRefresh != null) onRefresh.run();
                            if (pickerDlg != null && pickerDlg.isShowing()) pickerDlg.dismiss();
                            return;
                        }
                        if (status == SaveManager.DIR_ERR_NEEDS_ALL_FILES_ACCESS) {
                            String msg = D4TLocale.pick(
                                    "All Files Access permission is required for shared external folders.",
                                    "Izin Akses Semua File diperlukan untuk folder penyimpanan eksternal.");
                            if (errTv != null) {
                                errTv.setText(msg);
                                errTv.setVisibility(View.VISIBLE);
                            }
                            showAllFilesAccessDialog(activity, path);
                            return;
                        }
                        if (status == SaveManager.DIR_ERR_SANDBOX_RESERVED) {
                            String msg = D4TLocale.pick(
                                    "sandbox_userdata is reserved for Sandbox 100% mode and cannot be used for Story saves.",
                                    "Folder sandbox_userdata khusus untuk mode Sandbox 100% dan tidak dapat dipakai untuk save Story.");
                            if (errTv != null) {
                                errTv.setText(msg);
                                errTv.setVisibility(View.VISIBLE);
                            }
                            Toast.makeText(activity, msg, Toast.LENGTH_LONG).show();
                            return;
                        }
                        String msg = D4TLocale.pick(
                                "Folder cannot be created or is not writable: " + path,
                                "Folder tidak dapat dibuat atau tidak dapat ditulisi: " + path);
                        if (errTv != null) {
                            errTv.setText(msg);
                            errTv.setVisibility(View.VISIBLE);
                        }
                        Toast.makeText(activity, msg, Toast.LENGTH_LONG).show();
                    }
                });
            }
        });
    }

    private static void showAllFilesAccessDialog(final LauncherActivity activity, final String targetPath) {
        if (!isActivityAlive(activity)) return;
        LinearLayout card = makeCardShell(activity);
        final Dialog dlg = createLauncherModal(activity, card, 480, 0);

        TextView title = new TextView(activity);
        title.setText(D4TLocale.pick("ALL FILES ACCESS REQUIRED", "IZIN AKSES SEMUA FILE DIPERLUKAN"));
        title.setTextColor(LauncherUiTheme.TEXT_PRIMARY);
        title.setTextSize(17f);
        title.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        card.addView(title);

        String displayTarget = (targetPath != null && !targetPath.isEmpty())
                ? targetPath
                : "/storage/emulated/0/Download/GTAV_Saves";
        TextView msg = new TextView(activity);
        msg.setText(D4TLocale.pick(
                "Android requires All Files Access permission to read and write GTA V save files in shared storage:\n\n"
                        + displayTarget
                        + "\n\nGrant permission in Android Settings, then return and select this folder again.",
                "Android memerlukan izin Akses Semua File untuk membaca dan menulis file save GTA V di penyimpanan bersama:\n\n"
                        + displayTarget
                        + "\n\nBerikan izin di Pengaturan Android, lalu kembali dan pilih folder ini lagi."));
        msg.setTextColor(LauncherUiTheme.TEXT_SECONDARY);
        msg.setTextSize(13f);
        msg.setPadding(0, LauncherUiTheme.dp(activity, 8f), 0, LauncherUiTheme.dp(activity, 16f));
        card.addView(msg);

        LinearLayout actions = new LinearLayout(activity);
        actions.setOrientation(LinearLayout.HORIZONTAL);
        actions.setGravity(Gravity.END);

        TextView cancelBtn = LauncherUiTheme.makePillButton(activity, "Cancel", false, new View.OnClickListener() {
            @Override public void onClick(View v) { dlg.dismiss(); }
        });
        LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        clp.rightMargin = LauncherUiTheme.dp(activity, 8f);
        actions.addView(cancelBtn, clp);

        TextView grantBtn = LauncherUiTheme.makePillButton(
                activity,
                D4TLocale.pick("Grant Permission", "Berikan Izin"),
                true,
                new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        dlg.dismiss();
                        openAllFilesAccessSettings(activity);
                    }
                });
        actions.addView(grantBtn);

        card.addView(actions);
        dlg.show();
    }

    private static void openAllFilesAccessSettings(LauncherActivity activity) {
        if (activity == null) return;
        try {
            Intent intent = new Intent(Settings.ACTION_MANAGE_APP_ALL_FILES_ACCESS_PERMISSION,
                    Uri.parse("package:" + activity.getPackageName()));
            activity.startActivity(intent);
            return;
        } catch (Throwable ignored) {}
        try {
            Intent fallback = new Intent(Settings.ACTION_MANAGE_ALL_FILES_ACCESS_PERMISSION);
            activity.startActivity(fallback);
        } catch (Throwable ignored) {
            Toast.makeText(activity,
                    D4TLocale.pick(
                            "Open Android Settings > Apps > Special app access > All files access to grant permission.",
                            "Buka Pengaturan Android > Aplikasi > Akses aplikasi khusus > Akses semua file untuk memberi izin."),
                    Toast.LENGTH_LONG).show();
        }
    }

    private static void confirmDeleteSave(final LauncherActivity activity, final SaveManager.SaveSlotInfo info, final Runnable onRefresh) {
        LinearLayout card = makeCardShell(activity);
        final Dialog dlg = createLauncherModal(activity, card, 440, 0);

        TextView title = new TextView(activity);
        title.setText("DELETE " + info.fileName + "?");
        title.setTextColor(LauncherUiTheme.TEXT_PRIMARY);
        title.setTextSize(17f);
        title.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        card.addView(title);

        TextView msg = new TextView(activity);
        msg.setText(info.displayName);
        msg.setTextColor(LauncherUiTheme.TEXT_SECONDARY);
        msg.setTextSize(13f);
        msg.setPadding(0, LauncherUiTheme.dp(activity, 8f), 0, LauncherUiTheme.dp(activity, 16f));
        card.addView(msg);

        LinearLayout actions = new LinearLayout(activity);
        actions.setOrientation(LinearLayout.HORIZONTAL);
        actions.setGravity(Gravity.END);

        TextView cancelBtn = LauncherUiTheme.makePillButton(activity, "Cancel", false, new View.OnClickListener() {
            @Override public void onClick(View v) { dlg.dismiss(); }
        });
        LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        clp.rightMargin = LauncherUiTheme.dp(activity, 8f);
        actions.addView(cancelBtn, clp);

        TextView delBtn = LauncherUiTheme.makePillButton(activity, "Delete", false, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                final View btnRef = v;
                setBusy(btnRef, true);
                IO_EXEC.execute(new Runnable() {
                    @Override
                    public void run() {
                        final boolean deleted = SaveManager.deleteSave(info.file);
                        MAIN.post(new Runnable() {
                            @Override
                            public void run() {
                                setBusy(btnRef, false);
                                if (!isActivityAlive(activity)) return;
                                if (!deleted) {
                                    Toast.makeText(activity, "Failed to delete save file.", Toast.LENGTH_SHORT).show();
                                }
                                onRefresh.run();
                                if (dlg.isShowing()) dlg.dismiss();
                            }
                        });
                    }
                });
            }
        });
        delBtn.setTextColor(LauncherUiTheme.ACCENT_RED);
        delBtn.setBackground(LauncherUiTheme.pillDrawable(activity, 0x33FF6B6B, 0x55FF6B6B, LauncherUiTheme.STROKE_DANGER, 22f));
        actions.addView(delBtn);

        card.addView(actions);
        dlg.show();
    }

    private static void confirmStartNewGame(final LauncherActivity activity, final Runnable onRefresh) {
        LinearLayout card = makeCardShell(activity);
        final Dialog dlg = createLauncherModal(activity, card, 460, 0);

        TextView title = new TextView(activity);
        title.setText("START NEW GAME?");
        title.setTextColor(LauncherUiTheme.TEXT_PRIMARY);
        title.setTextSize(17f);
        title.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        card.addView(title);

        TextView msg = new TextView(activity);
        msg.setText("Active saves will be safely backed up before clearing slots so GTA V starts a fresh Prologue.");
        msg.setTextColor(LauncherUiTheme.TEXT_SECONDARY);
        msg.setTextSize(13f);
        msg.setPadding(0, LauncherUiTheme.dp(activity, 8f), 0, LauncherUiTheme.dp(activity, 16f));
        card.addView(msg);

        LinearLayout actions = new LinearLayout(activity);
        actions.setOrientation(LinearLayout.HORIZONTAL);
        actions.setGravity(Gravity.END);

        TextView cancelBtn = LauncherUiTheme.makePillButton(activity, "Cancel", false, new View.OnClickListener() {
            @Override public void onClick(View v) { dlg.dismiss(); }
        });
        LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        clp.rightMargin = LauncherUiTheme.dp(activity, 8f);
        actions.addView(cancelBtn, clp);

        TextView okBtn = LauncherUiTheme.makePillButton(activity, "Start New Game", true, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                final View btnRef = v;
                setBusy(btnRef, true);
                IO_EXEC.execute(new Runnable() {
                    @Override
                    public void run() {
                        final File backupResult = SaveManager.startNewGameWithBackup(activity);
                        MAIN.post(new Runnable() {
                            @Override
                            public void run() {
                                setBusy(btnRef, false);
                                if (!isActivityAlive(activity)) return;
                                if (backupResult != null) {
                                    Toast.makeText(activity, "Backed up saves and prepared New Game.", Toast.LENGTH_SHORT).show();
                                } else {
                                    Toast.makeText(activity, "Failed to back up saves. Existing saves were not deleted.", Toast.LENGTH_LONG).show();
                                }
                                onRefresh.run();
                                if (dlg.isShowing()) dlg.dismiss();
                            }
                        });
                    }
                });
            }
        });
        actions.addView(okBtn);

        card.addView(actions);
        dlg.show();
    }

    private static TextView makeToolbarPill(LauncherActivity activity, String label, boolean accent, View.OnClickListener onClick) {
        TextView btn = LauncherUiTheme.makePillButton(activity, label, accent, onClick);
        btn.setTextSize(12.2f);
        int ph = LauncherUiTheme.dp(activity, 10f);
        int pv = LauncherUiTheme.dp(activity, 10f);
        btn.setPadding(ph, pv, ph, pv);
        btn.setEllipsize(TextUtils.TruncateAt.END);
        return btn;
    }

    private static void showRestoreDialog(final LauncherActivity activity, final Runnable onRefresh) {
        final Dialog dlg = new Dialog(activity);
        dlg.requestWindowFeature(Window.FEATURE_NO_TITLE);
        dlg.setCancelable(true);
        dlg.setCanceledOnTouchOutside(true);

        int pad = LauncherUiTheme.dp(activity, 18f);
        LinearLayout card = new LinearLayout(activity);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setPadding(pad, pad, pad, pad);
        card.setBackground(LauncherUiTheme.cardDrawable(activity, LauncherUiTheme.CARD_BG, LauncherUiTheme.STROKE_SUBTLE, 18f));

        final boolean[] selectMode = new boolean[]{false};
        final LinkedHashSet<String> selectedPaths = new LinkedHashSet<>();
        final List<SaveManager.BackupInfo> currentBackups = new ArrayList<>();
        final int[] loadGen = new int[]{0};
        final Runnable[] renderBackupsRef = new Runnable[1];
        final Runnable[] rebuildListRef = new Runnable[1];
        final Runnable[] updateSelectBarRef = new Runnable[1];

        LinearLayout header = new LinearLayout(activity);
        header.setOrientation(LinearLayout.HORIZONTAL);
        header.setGravity(Gravity.CENTER_VERTICAL);

        LinearLayout titleCol = new LinearLayout(activity);
        titleCol.setOrientation(LinearLayout.VERTICAL);

        TextView title = new TextView(activity);
        title.setText("RESTORE BACKUP");
        title.setTextColor(LauncherUiTheme.TEXT_PRIMARY);
        title.setTextSize(17.5f);
        title.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        titleCol.addView(title);

        TextView sub = new TextView(activity);
        sub.setText("Active saves are snapshotted automatically before restoring, and the newest restored slot loads next.");
        sub.setTextColor(LauncherUiTheme.TEXT_SECONDARY);
        sub.setTextSize(11.5f);
        sub.setPadding(0, LauncherUiTheme.dp(activity, 3f), LauncherUiTheme.dp(activity, 10f), 0);
        titleCol.addView(sub);

        header.addView(titleCol, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        final LinearLayout selectBar = new LinearLayout(activity);
        selectBar.setOrientation(LinearLayout.HORIZONTAL);
        selectBar.setGravity(Gravity.CENTER_VERTICAL);
        selectBar.setVisibility(View.GONE);

        final TextView selectBtn = LauncherUiTheme.makePillButton(activity, "Select", false, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                if (currentBackups.isEmpty()) {
                    Toast.makeText(activity, "No backups available to select.", Toast.LENGTH_SHORT).show();
                    return;
                }
                selectedPaths.clear();
                selectMode[0] = true;
                v.setVisibility(View.GONE);
                selectBar.setVisibility(View.VISIBLE);
                renderBackupsRef[0].run();
            }
        });
        LinearLayout.LayoutParams sblp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        sblp.rightMargin = LauncherUiTheme.dp(activity, 8f);
        header.addView(selectBtn, sblp);

        TextView closeBtn = LauncherUiTheme.makePillButton(activity, "Close", false, new View.OnClickListener() {
            @Override public void onClick(View v) { dlg.dismiss(); }
        });
        header.addView(closeBtn);

        LinearLayout.LayoutParams hlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        hlp.bottomMargin = LauncherUiTheme.dp(activity, 12f);
        card.addView(header, hlp);

        // Multi-Select Restore Bar (shown only after tapping Select beside Close)
        int gap = LauncherUiTheme.dp(activity, 8f);
        LinearLayout.LayoutParams barLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        barLp.bottomMargin = LauncherUiTheme.dp(activity, 12f);

        final TextView selectAllBtn = makeToolbarPill(activity, "Select All", false, null);
        LinearLayout.LayoutParams salp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        salp.rightMargin = gap;
        selectBar.addView(selectAllBtn, salp);

        final TextView selectHintTv = new TextView(activity);
        selectHintTv.setTextColor(LauncherUiTheme.TEXT_SECONDARY);
        selectHintTv.setTextSize(12.5f);
        selectHintTv.setTypeface(LauncherUiTheme.uiFont(true));
        selectHintTv.setSingleLine(true);
        selectHintTv.setEllipsize(TextUtils.TruncateAt.END);
        selectBar.addView(selectHintTv, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        TextView cancelSelBtn = makeToolbarPill(activity, "Cancel", false, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                selectedPaths.clear();
                selectMode[0] = false;
                selectBar.setVisibility(View.GONE);
                selectBtn.setVisibility(currentBackups.isEmpty() ? View.GONE : View.VISIBLE);
                renderBackupsRef[0].run();
            }
        });
        LinearLayout.LayoutParams cslp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        cslp.leftMargin = gap;
        cslp.rightMargin = gap;
        selectBar.addView(cancelSelBtn, cslp);

        final TextView confirmBtn = makeToolbarPill(activity, "Confirm", true, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                if (selectedPaths.isEmpty()) {
                    Toast.makeText(activity, "Select at least 1 backup first.", Toast.LENGTH_SHORT).show();
                    return;
                }
                List<SaveManager.BackupInfo> chosen = new ArrayList<>();
                for (SaveManager.BackupInfo info : currentBackups) {
                    if (selectedPaths.contains(info.dir.getAbsolutePath())) {
                        chosen.add(info);
                    }
                }
                confirmRestoreSelectedBackups(activity, chosen, dlg, onRefresh);
            }
        });
        selectBar.addView(confirmBtn, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        card.addView(selectBar, barLp);

        card.addView(LauncherUiTheme.makeDivider(activity));

        final LinearLayout list = new LinearLayout(activity);
        list.setOrientation(LinearLayout.VERTICAL);

        ScrollView scroll = new ScrollView(activity);
        scroll.setPadding(0, LauncherUiTheme.dp(activity, 10f), 0, 0);
        scroll.addView(list);
        card.addView(scroll, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));

        updateSelectBarRef[0] = new Runnable() {
            @Override
            public void run() {
                int sel = selectedPaths.size();
                int tot = currentBackups.size();
                boolean allSelected = tot > 0 && sel >= tot;
                selectAllBtn.setText(allSelected ? "Clear All" : "Select All");
                selectHintTv.setText(sel == 0
                        ? "Tap backups to select for restore"
                        : (sel + " of " + tot + " selected"));
                confirmBtn.setText(sel > 0 ? ("Confirm (" + sel + ")") : "Confirm");
                if (sel > 0) {
                    confirmBtn.setTextColor(0xFF080C12);
                    confirmBtn.setBackground(LauncherUiTheme.pillDrawable(
                            activity, LauncherUiTheme.ACCENT, 0xFF7EC0FF, 0x00000000, 22f));
                } else {
                    confirmBtn.setTextColor(LauncherUiTheme.TEXT_MUTED);
                    confirmBtn.setBackground(LauncherUiTheme.pillDrawable(
                            activity, LauncherUiTheme.CARD_SURFACE, LauncherUiTheme.PILL_BG_PRESSED,
                            LauncherUiTheme.STROKE_SUBTLE, 22f));
                }
            }
        };

        selectAllBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                boolean allSelected = !currentBackups.isEmpty() && selectedPaths.size() >= currentBackups.size();
                selectedPaths.clear();
                if (!allSelected) {
                    for (SaveManager.BackupInfo info : currentBackups) {
                        selectedPaths.add(info.dir.getAbsolutePath());
                    }
                }
                renderBackupsRef[0].run();
            }
        });

        final SimpleDateFormat df = new SimpleDateFormat("yyyy-MM-dd  HH:mm", Locale.US);

        renderBackupsRef[0] = new Runnable() {
            @Override
            public void run() {
                list.removeAllViews();
                if (currentBackups.isEmpty()) {
                    selectMode[0] = false;
                    selectedPaths.clear();
                    selectBar.setVisibility(View.GONE);
                    selectBtn.setVisibility(View.GONE);

                    LinearLayout empty = new LinearLayout(activity);
                    empty.setOrientation(LinearLayout.VERTICAL);
                    empty.setGravity(Gravity.CENTER);
                    int ep = LauncherUiTheme.dp(activity, 24f);
                    empty.setPadding(ep, ep, ep, ep);
                    empty.setBackground(LauncherUiTheme.cardDrawable(activity, LauncherUiTheme.CARD_SURFACE, LauncherUiTheme.STROKE_SUBTLE, 14f));
                    TextView t1 = new TextView(activity);
                    t1.setText("No backups available in this save folder.");
                    t1.setTextColor(LauncherUiTheme.TEXT_PRIMARY);
                    t1.setTextSize(14.5f);
                    t1.setTypeface(LauncherUiTheme.uiFont(true));
                    empty.addView(t1);
                    TextView t2 = new TextView(activity);
                    t2.setText("Use Backup Now in Save Manager to select saves, or Start New Game to archive them automatically.");
                    t2.setTextColor(LauncherUiTheme.TEXT_SECONDARY);
                    t2.setTextSize(12f);
                    t2.setGravity(Gravity.CENTER);
                    t2.setPadding(0, LauncherUiTheme.dp(activity, 5f), 0, 0);
                    empty.addView(t2);
                    list.addView(empty);
                    return;
                }

                selectBtn.setVisibility(selectMode[0] ? View.GONE : View.VISIBLE);
                if (selectMode[0]) {
                    updateSelectBarRef[0].run();
                }

                for (final SaveManager.BackupInfo info : currentBackups) {
                    list.addView(buildBackupCard(
                            activity, info, df, selectMode[0], selectedPaths,
                            updateSelectBarRef[0], dlg, rebuildListRef[0], onRefresh));
                }
            }
        };

        rebuildListRef[0] = new Runnable() {
            @Override
            public void run() {
                final int myGen = ++loadGen[0];
                IO_EXEC.execute(new Runnable() {
                    @Override
                    public void run() {
                        final List<SaveManager.BackupInfo> backups = SaveManager.listBackupInfos(activity);
                        MAIN.post(new Runnable() {
                            @Override
                            public void run() {
                                if (!isActivityAlive(activity) || !dlg.isShowing() || myGen != loadGen[0]) return;
                                currentBackups.clear();
                                currentBackups.addAll(backups);
                                renderBackupsRef[0].run();
                            }
                        });
                    }
                });
            }
        };

        dlg.setContentView(card);
        Window win = dlg.getWindow();
        if (win != null) {
            win.setBackgroundDrawable(new ColorDrawable(0x00000000));
            int sw = activity.getResources().getDisplayMetrics().widthPixels;
            int sh = activity.getResources().getDisplayMetrics().heightPixels;
            int w = Math.min(LauncherUiTheme.dp(activity, 640f), sw - LauncherUiTheme.dp(activity, 28f));
            int h = Math.min(LauncherUiTheme.dp(activity, 450f), sh - LauncherUiTheme.dp(activity, 24f));
            win.setLayout(w, h);
        }
        dlg.show();
        rebuildListRef[0].run();
    }

    private static View buildBackupCard(
            final LauncherActivity activity,
            final SaveManager.BackupInfo info,
            SimpleDateFormat df,
            final boolean selectMode,
            final LinkedHashSet<String> selectedPaths,
            final Runnable onSelectionChanged,
            final Dialog parentDlg,
            final Runnable onRebuildBackups,
            final Runnable onRefreshMain) {
        final String pathKey = info.dir.getAbsolutePath();
        boolean isChecked = selectMode && selectedPaths.contains(pathKey);

        int padH = LauncherUiTheme.dp(activity, 14f);
        int padV = LauncherUiTheme.dp(activity, 12f);
        final LinearLayout box = new LinearLayout(activity);
        box.setOrientation(LinearLayout.HORIZONTAL);
        box.setGravity(Gravity.CENTER_VERTICAL);
        box.setPadding(padH, padV, padH, padV);
        box.setBackground(LauncherUiTheme.cardDrawable(
                activity,
                isChecked ? LauncherUiTheme.PILL_BG_ACTIVE : LauncherUiTheme.CARD_SURFACE,
                isChecked ? LauncherUiTheme.STROKE_ACTIVE : LauncherUiTheme.STROKE_SUBTLE,
                14f));

        if (selectMode) {
            int cbSize = LauncherUiTheme.dp(activity, 26f);
            final TextView checkBox = new TextView(activity);
            checkBox.setGravity(Gravity.CENTER);
            checkBox.setTextSize(15f);
            checkBox.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
            checkBox.setIncludeFontPadding(false);
            paintCheckbox(activity, checkBox, isChecked);

            LinearLayout.LayoutParams cblp = new LinearLayout.LayoutParams(cbSize, cbSize);
            cblp.rightMargin = LauncherUiTheme.dp(activity, 14f);
            box.addView(checkBox, cblp);

            View.OnClickListener toggleListener = new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    boolean nowChecked;
                    if (selectedPaths.contains(pathKey)) {
                        selectedPaths.remove(pathKey);
                        nowChecked = false;
                    } else {
                        selectedPaths.add(pathKey);
                        nowChecked = true;
                    }
                    paintCheckbox(activity, checkBox, nowChecked);
                    box.setBackground(LauncherUiTheme.cardDrawable(
                            activity,
                            nowChecked ? LauncherUiTheme.PILL_BG_ACTIVE : LauncherUiTheme.CARD_SURFACE,
                            nowChecked ? LauncherUiTheme.STROKE_ACTIVE : LauncherUiTheme.STROKE_SUBTLE,
                            14f));
                    if (onSelectionChanged != null) onSelectionChanged.run();
                }
            };
            box.setClickable(true);
            box.setFocusable(true);
            box.setOnClickListener(toggleListener);
            checkBox.setOnClickListener(toggleListener);
        }

        LinearLayout col = new LinearLayout(activity);
        col.setOrientation(LinearLayout.VERTICAL);

        String heading;
        if (info.latestMission != null && !info.latestMission.isEmpty()) {
            heading = info.latestPercent >= 0f
                    ? String.format(Locale.US, "%s  ·  %.1f%%", info.latestMission, info.latestPercent)
                    : info.latestMission;
        } else {
            heading = info.name;
        }

        TextView titleTv = new TextView(activity);
        titleTv.setText(heading);
        titleTv.setTextColor(LauncherUiTheme.TEXT_PRIMARY);
        titleTv.setTextSize(14f);
        titleTv.setTypeface(LauncherUiTheme.uiFont(true));
        titleTv.setSingleLine(true);
        titleTv.setEllipsize(TextUtils.TruncateAt.END);
        col.addView(titleTv);

        String sizeStr = info.totalBytes >= 1024L * 1024L
                ? String.format(Locale.US, "%.2f MB", info.totalBytes / (1024f * 1024f))
                : String.format(Locale.US, "%.1f KB", info.totalBytes / 1024f);
        String meta = info.name + "  ·  " + df.format(new Date(info.lastModified))
                + "  ·  " + info.slotCount + (info.slotCount == 1 ? " slot" : " slots")
                + "  ·  " + sizeStr;

        TextView metaTv = new TextView(activity);
        metaTv.setText(meta);
        metaTv.setTextColor(LauncherUiTheme.TEXT_SECONDARY);
        metaTv.setTextSize(11f);
        metaTv.setTypeface(LauncherUiTheme.uiFont(false));
        metaTv.setSingleLine(true);
        metaTv.setEllipsize(TextUtils.TruncateAt.END);
        metaTv.setPadding(0, LauncherUiTheme.dp(activity, 3f), LauncherUiTheme.dp(activity, 10f), 0);
        col.addView(metaTv);

        box.addView(col, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        if (!selectMode) {
            TextView delBtn = LauncherUiTheme.makePillButton(activity, "Delete", false, new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    confirmDeleteBackup(activity, info, onRebuildBackups);
                }
            });
            delBtn.setTextSize(12f);
            delBtn.setPadding(LauncherUiTheme.dp(activity, 12f), LauncherUiTheme.dp(activity, 8f),
                    LauncherUiTheme.dp(activity, 12f), LauncherUiTheme.dp(activity, 8f));
            delBtn.setMinimumHeight(LauncherUiTheme.dp(activity, 36f));
            delBtn.setTextColor(LauncherUiTheme.ACCENT_RED);
            delBtn.setBackground(LauncherUiTheme.pillDrawable(activity, 0x2AFF6B6B, 0x4DFF6B6B, LauncherUiTheme.STROKE_DANGER, 18f));
            LinearLayout.LayoutParams dlp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            dlp.rightMargin = LauncherUiTheme.dp(activity, 8f);
            box.addView(delBtn, dlp);

            TextView restoreBtn = LauncherUiTheme.makePillButton(activity, "Restore", true, new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    confirmRestoreBackup(activity, info, parentDlg, onRefreshMain);
                }
            });
            restoreBtn.setTextSize(12f);
            restoreBtn.setPadding(LauncherUiTheme.dp(activity, 14f), LauncherUiTheme.dp(activity, 8f),
                    LauncherUiTheme.dp(activity, 14f), LauncherUiTheme.dp(activity, 8f));
            restoreBtn.setMinimumHeight(LauncherUiTheme.dp(activity, 36f));
            box.addView(restoreBtn);
        }

        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.bottomMargin = LauncherUiTheme.dp(activity, 8f);
        box.setLayoutParams(lp);
        return box;
    }

    private static void confirmRestoreSelectedBackups(
            final LauncherActivity activity,
            final List<SaveManager.BackupInfo> chosenBackups,
            final Dialog restoreListDlg,
            final Runnable onRefreshMain) {
        LinearLayout card = makeCardShell(activity);
        final Dialog dlg = createLauncherModal(activity, card, 460, 0);

        TextView title = new TextView(activity);
        title.setText("RESTORE SELECTED BACKUPS?");
        title.setTextColor(LauncherUiTheme.TEXT_PRIMARY);
        title.setTextSize(17f);
        title.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        card.addView(title);

        int count = chosenBackups.size();
        TextView msg = new TextView(activity);
        msg.setText("Restore " + count + (count == 1 ? " selected backup" : " selected backups")
                + "?\n\nYour current active saves will be snapshotted first, and the newest restored slot will be set as ACTIVE / NEXT TO LOAD.");
        msg.setTextColor(LauncherUiTheme.TEXT_SECONDARY);
        msg.setTextSize(13f);
        msg.setPadding(0, LauncherUiTheme.dp(activity, 8f), 0, LauncherUiTheme.dp(activity, 16f));
        card.addView(msg);

        LinearLayout actions = new LinearLayout(activity);
        actions.setOrientation(LinearLayout.HORIZONTAL);
        actions.setGravity(Gravity.END);

        TextView cancelBtn = LauncherUiTheme.makePillButton(activity, "Cancel", false, new View.OnClickListener() {
            @Override public void onClick(View v) { dlg.dismiss(); }
        });
        LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        clp.rightMargin = LauncherUiTheme.dp(activity, 8f);
        actions.addView(cancelBtn, clp);

        TextView okBtn = LauncherUiTheme.makePillButton(activity, "Restore Selected", true, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                final List<File> dirs = new ArrayList<>();
                for (SaveManager.BackupInfo b : chosenBackups) dirs.add(b.dir);
                final View btnRef = v;
                setBusy(btnRef, true);
                IO_EXEC.execute(new Runnable() {
                    @Override
                    public void run() {
                        final boolean ok = SaveManager.restoreMultipleBackups(activity, dirs);
                        MAIN.post(new Runnable() {
                            @Override
                            public void run() {
                                setBusy(btnRef, false);
                                if (!isActivityAlive(activity)) return;
                                if (ok) {
                                    Toast.makeText(activity, "Restored " + dirs.size()
                                            + (dirs.size() == 1 ? " backup" : " backups") + " & set to load next.", Toast.LENGTH_SHORT).show();
                                    onRefreshMain.run();
                                    if (dlg.isShowing()) dlg.dismiss();
                                    if (restoreListDlg != null && restoreListDlg.isShowing()) restoreListDlg.dismiss();
                                } else {
                                    Toast.makeText(activity, "Failed to restore selected backups.", Toast.LENGTH_SHORT).show();
                                    if (dlg.isShowing()) dlg.dismiss();
                                }
                            }
                        });
                    }
                });
            }
        });
        actions.addView(okBtn);

        card.addView(actions);
        dlg.show();
    }

    private static void confirmRestoreBackup(
            final LauncherActivity activity,
            final SaveManager.BackupInfo info,
            final Dialog parentDlg,
            final Runnable onRefreshMain) {
        LinearLayout card = makeCardShell(activity);
        final Dialog dlg = createLauncherModal(activity, card, 460, 0);

        TextView title = new TextView(activity);
        title.setText("RESTORE BACKUP?");
        title.setTextColor(LauncherUiTheme.TEXT_PRIMARY);
        title.setTextSize(17f);
        title.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        card.addView(title);

        String label = (info.latestMission != null && !info.latestMission.isEmpty())
                ? info.latestMission + " (" + info.name + ")"
                : info.name;
        TextView msg = new TextView(activity);
        msg.setText("Restore " + label + "?\n\nYour current active saves will be snapshotted first, and the newest slot in this backup will be set as ACTIVE / NEXT TO LOAD.");
        msg.setTextColor(LauncherUiTheme.TEXT_SECONDARY);
        msg.setTextSize(13f);
        msg.setPadding(0, LauncherUiTheme.dp(activity, 8f), 0, LauncherUiTheme.dp(activity, 16f));
        card.addView(msg);

        LinearLayout actions = new LinearLayout(activity);
        actions.setOrientation(LinearLayout.HORIZONTAL);
        actions.setGravity(Gravity.END);

        TextView cancelBtn = LauncherUiTheme.makePillButton(activity, "Cancel", false, new View.OnClickListener() {
            @Override public void onClick(View v) { dlg.dismiss(); }
        });
        LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        clp.rightMargin = LauncherUiTheme.dp(activity, 8f);
        actions.addView(cancelBtn, clp);

        TextView okBtn = LauncherUiTheme.makePillButton(activity, "Restore Now", true, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                final View btnRef = v;
                setBusy(btnRef, true);
                IO_EXEC.execute(new Runnable() {
                    @Override
                    public void run() {
                        final boolean ok = SaveManager.restoreBackup(activity, info.dir);
                        MAIN.post(new Runnable() {
                            @Override
                            public void run() {
                                setBusy(btnRef, false);
                                if (!isActivityAlive(activity)) return;
                                if (ok) {
                                    Toast.makeText(activity, "Backup restored & set to load next.", Toast.LENGTH_SHORT).show();
                                    onRefreshMain.run();
                                    if (dlg.isShowing()) dlg.dismiss();
                                    if (parentDlg != null && parentDlg.isShowing()) parentDlg.dismiss();
                                } else {
                                    Toast.makeText(activity, "Failed to restore backup.", Toast.LENGTH_SHORT).show();
                                    if (dlg.isShowing()) dlg.dismiss();
                                }
                            }
                        });
                    }
                });
            }
        });
        actions.addView(okBtn);

        card.addView(actions);
        dlg.show();
    }

    private static void confirmDeleteBackup(
            final LauncherActivity activity,
            final SaveManager.BackupInfo info,
            final Runnable onRebuildBackups) {
        LinearLayout card = makeCardShell(activity);
        final Dialog dlg = createLauncherModal(activity, card, 440, 0);

        TextView title = new TextView(activity);
        title.setText("DELETE BACKUP?");
        title.setTextColor(LauncherUiTheme.TEXT_PRIMARY);
        title.setTextSize(17f);
        title.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        card.addView(title);

        TextView msg = new TextView(activity);
        msg.setText("Permanently remove " + info.name + " (" + info.slotCount + (info.slotCount == 1 ? " slot" : " slots") + ")? Your active saves will not be affected.");
        msg.setTextColor(LauncherUiTheme.TEXT_SECONDARY);
        msg.setTextSize(13f);
        msg.setPadding(0, LauncherUiTheme.dp(activity, 8f), 0, LauncherUiTheme.dp(activity, 16f));
        card.addView(msg);

        LinearLayout actions = new LinearLayout(activity);
        actions.setOrientation(LinearLayout.HORIZONTAL);
        actions.setGravity(Gravity.END);

        TextView cancelBtn = LauncherUiTheme.makePillButton(activity, "Cancel", false, new View.OnClickListener() {
            @Override public void onClick(View v) { dlg.dismiss(); }
        });
        LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        clp.rightMargin = LauncherUiTheme.dp(activity, 8f);
        actions.addView(cancelBtn, clp);

        TextView delBtn = LauncherUiTheme.makePillButton(activity, "Delete", false, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                final View btnRef = v;
                setBusy(btnRef, true);
                IO_EXEC.execute(new Runnable() {
                    @Override
                    public void run() {
                        final boolean ok = SaveManager.deleteBackup(activity, info.dir);
                        MAIN.post(new Runnable() {
                            @Override
                            public void run() {
                                setBusy(btnRef, false);
                                if (!isActivityAlive(activity)) return;
                                if (ok) {
                                    Toast.makeText(activity, "Backup deleted.", Toast.LENGTH_SHORT).show();
                                    onRebuildBackups.run();
                                } else {
                                    Toast.makeText(activity, "Failed to delete backup.", Toast.LENGTH_SHORT).show();
                                }
                                if (dlg.isShowing()) dlg.dismiss();
                            }
                        });
                    }
                });
            }
        });
        delBtn.setTextColor(LauncherUiTheme.ACCENT_RED);
        delBtn.setBackground(LauncherUiTheme.pillDrawable(activity, 0x33FF6B6B, 0x55FF6B6B, LauncherUiTheme.STROKE_DANGER, 22f));
        actions.addView(delBtn);

        card.addView(actions);
        dlg.show();
    }
}
