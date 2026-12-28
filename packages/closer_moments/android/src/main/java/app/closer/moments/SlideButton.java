package app.closer.moments;

import android.annotation.SuppressLint;
import android.app.Activity;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.view.Gravity;
import android.view.HapticFeedbackConstants;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.FrameLayout;
import android.widget.TextView;

/**
 * Slid to the end to turn an alarm off, so a pocket or a sleepy tap can't. A
 * tap shows how. A screen reader, a switch or a keyboard just presses it.
 */
@SuppressLint("ViewConstructor")
final class SlideButton extends FrameLayout {
    /** Far enough to mean it. */
    private static final float ENOUGH = 0.7f;

    private final View knob;
    private final TextView label;
    private final int edge;

    private float grabbedAt;
    private boolean dragging;
    private boolean done;

    SlideButton(Activity activity, Look look, String hint, String spoken, Runnable onDone) {
        super(activity);
        edge = look.dp(6);
        int size = look.dp(60);
        setBackground(look.shape(0xFFFFFFFF, look.dp(36)));
        setMinimumHeight(size + 2 * edge);

        label = look.text(hint, 18, 0xFF1E1B3A, Look.BOLD);
        // Clear of the knob, on both sides so it stays in the middle.
        label.setPadding(size + 2 * edge, look.dp(8), size + 2 * edge, look.dp(8));
        addView(label, new LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT, Gravity.CENTER_VERTICAL));
        knob = new Knob(activity);
        LayoutParams at = new LayoutParams(size, size, Gravity.CENTER_VERTICAL | Gravity.LEFT);
        at.leftMargin = edge;
        addView(knob, at);

        setContentDescription(spoken);
        label.setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);
        setFocusable(true);
        setOnClickListener(v -> {
            if (done) return;
            done = true;
            onDone.run();
        });
    }

    private float room() {
        return Math.max(1, getWidth() - knob.getWidth() - 2 * edge);
    }

    @Override
    public boolean onInterceptTouchEvent(MotionEvent e) {
        return true;
    }

    @SuppressLint("ClickableViewAccessibility")
    @Override
    public boolean onTouchEvent(MotionEvent e) {
        if (done) return true;
        switch (e.getActionMasked()) {
            case MotionEvent.ACTION_DOWN:
                knob.animate().cancel();
                grabbedAt = e.getX() - knob.getTranslationX();
                dragging = e.getX() <= knob.getX() + knob.getWidth() + edge;
                getParent().requestDisallowInterceptTouchEvent(true);
                if (!dragging) showHow();
                return true;
            case MotionEvent.ACTION_MOVE:
                if (dragging) move(e.getX() - grabbedAt);
                return true;
            case MotionEvent.ACTION_UP:
                if (!dragging) return true;
                dragging = false;
                if (knob.getTranslationX() >= room() * ENOUGH) {
                    move(room());
                    performHapticFeedback(HapticFeedbackConstants.LONG_PRESS);
                    performClick();
                } else if (knob.getTranslationX() < edge) {
                    showHow();
                } else {
                    back();
                }
                return true;
            case MotionEvent.ACTION_CANCEL:
                dragging = false;
                back();
                return true;
            default:
                return true;
        }
    }

    private void move(float by) {
        float x = Math.max(0, Math.min(by, room()));
        knob.setTranslationX(x);
        label.setAlpha(1 - Math.min(1, x / room() * 1.6f));
    }

    private void showHow() {
        knob.animate().translationX(room() * 0.2f).setDuration(160).withEndAction(this::back);
    }

    private void back() {
        knob.animate().translationX(0).setDuration(200);
        label.animate().alpha(1).setDuration(200);
    }

    @Override
    public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo info) {
        super.onInitializeAccessibilityNodeInfo(info);
        info.setClassName("android.widget.Button");
    }

    /** A violet disc with an arrow. */
    private static final class Knob extends View {
        private final Paint disc = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint arrow = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Path path = new Path();

        Knob(Activity activity) {
            super(activity);
            disc.setColor(Look.VIOLET);
            arrow.setColor(0xFFFFFFFF);
            arrow.setStyle(Paint.Style.STROKE);
            arrow.setStrokeCap(Paint.Cap.ROUND);
            arrow.setStrokeJoin(Paint.Join.ROUND);
        }

        @Override
        protected void onDraw(Canvas canvas) {
            float s = getWidth() / 60f;
            canvas.drawCircle(getWidth() / 2f, getHeight() / 2f, getWidth() / 2f, disc);
            arrow.setStrokeWidth(3.6f * s);
            for (int i = 0; i < 2; i++) {
                arrow.setAlpha(i == 0 ? 130 : 255);
                path.rewind();
                path.moveTo((21 + 11 * i) * s, 21 * s);
                path.lineTo((30 + 11 * i) * s, 30 * s);
                path.lineTo((21 + 11 * i) * s, 39 * s);
                canvas.drawPath(path, arrow);
            }
        }
    }
}
