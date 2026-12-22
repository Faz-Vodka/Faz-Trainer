package com.thegwchr.fuzzy;
import android.app.Activity;
import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.graphics.Typeface;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.util.Map;

public class GtaFrontend {
    public static class Row extends LinearLayout {
        public final TextView label = null;
        public final TextView value = null;
        public Runnable onSelect;
        public boolean selectedRow;
        public Row(Context ctx, CharSequence text) { super(ctx); }
        void refresh() {}
        void setSelectedRow(boolean sel) {}
    }

    static final class Shown {
        final Dialog dialog = null;
        final Map<Integer, View> buttons = null;
        Shown(Dialog d) {}
    }

    static final class Builder {
        Builder(Activity activity, CharSequence title) {}
        Builder setItems(String[] items, DialogInterface.OnClickListener l) { return this; }
        Builder setMessage(CharSequence msg) { return this; }
        Builder setNegativeButton(String label, DialogInterface.OnClickListener l) { return this; }
        Builder setNeutralButton(String label, DialogInterface.OnClickListener l) { return this; }
        Builder setPositiveButton(String label, DialogInterface.OnClickListener l) { return this; }
        Builder setView(View v) { return this; }
        Shown show() { return null; }
    }

    static int dp(Context ctx, float dp) { return 0; }
    static Typeface font(Context ctx) { return null; }
    static float uiScale(Context ctx) { return 1f; }
    static TextView text(Context ctx, CharSequence t, float sp, int col, boolean bold) { return null; }
}
