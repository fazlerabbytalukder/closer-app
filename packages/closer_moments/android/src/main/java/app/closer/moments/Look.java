package app.closer.moments;

import android.app.Activity;
import android.content.res.ColorStateList;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.RippleDrawable;
import android.os.Build;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.LinearLayout;
import android.widget.TextView;

/** The app's look, drawn natively so it's there at once with the app closed. */
final class Look {
    static final int VIOLET = 0xFF6A3DF0;
    static final String BOLD = "Nunito/Nunito-Bold.ttf";
    static final String SEMI_BOLD = "Nunito/Nunito-SemiBold.ttf";

    private final Activity activity;

    Look(Activity activity) {
        this.activity = activity;
    }

    TextView text(String value, float sp, int color, String font) {
        TextView t = new TextView(activity);
        t.setText(value);
        t.setTextSize(TypedValue.COMPLEX_UNIT_SP, sp);
        t.setTextColor(color);
        t.setGravity(Gravity.CENTER);
        if (font != null) t.setTypeface(font(font));
        return t;
    }

    TextView heading(String value, float sp, int color) {
        TextView t = text(value, sp, color, "Fredoka/Fredoka-Variable.ttf");
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            // The app's heading weight; without it the font draws its thinnest.
            t.setFontVariationSettings("'wght' 500");
        }
        return t;
    }

    TextView emoji(String value, float sp) {
        TextView t = text(value, sp, 0xFF1E1B3A, null);
        t.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);
        return t;
    }

    TextView button(String label, float sp, int color, int fill, Runnable onTap) {
        TextView t = text(label, sp, color, BOLD);
        t.setMinHeight(dp(54));
        t.setBackground(ripple(fill, dp(32)));
        t.setOnClickListener(v -> onTap.run());
        t.setFocusable(true);
        t.setAccessibilityDelegate(new View.AccessibilityDelegate() {
            @Override
            public void onInitializeAccessibilityNodeInfo(View host, AccessibilityNodeInfo info) {
                super.onInitializeAccessibilityNodeInfo(host, info);
                info.setClassName("android.widget.Button");
            }
        });
        return t;
    }

    GradientDrawable shape(int color, int radius) {
        GradientDrawable shape = new GradientDrawable();
        shape.setColor(color);
        shape.setCornerRadius(radius);
        return shape;
    }

    RippleDrawable ripple(int color, int radius) {
        return new RippleDrawable(ColorStateList.valueOf(0x33A98BFF), shape(color, radius), shape(-1, radius));
    }

    LinearLayout.LayoutParams row(int topDp) {
        LinearLayout.LayoutParams p = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        p.topMargin = dp(topDp);
        return p;
    }

    /** One of the app's own fonts, or the phone's if it isn't there. */
    private Typeface font(String file) {
        try {
            return Typeface.createFromAsset(activity.getAssets(), "flutter_assets/assets/fonts/" + file);
        } catch (RuntimeException e) {
            return Typeface.DEFAULT_BOLD;
        }
    }

    int dp(float v) {
        return Math.round(TypedValue.applyDimension(
                TypedValue.COMPLEX_UNIT_DIP, v, activity.getResources().getDisplayMetrics()));
    }
}
