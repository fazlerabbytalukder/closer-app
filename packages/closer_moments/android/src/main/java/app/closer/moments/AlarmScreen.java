package app.closer.moments;

import android.animation.ValueAnimator;
import android.app.Activity;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.PixelFormat;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.os.Build;
import android.text.format.DateFormat;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.LinearInterpolator;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import java.util.Arrays;

/**
 * A ringing alarm, like the phone's own: what it's for, "Turn off", and when
 * to ring again instead. Turned off, it stays a moment so it can still be set
 * to ring again. Shown by {@link MomentActivity}, over the lock screen.
 */
final class AlarmScreen {
    enum State {
        RINGING,

        /** It rang its time out, and the event is still to come. */
        MISSED,

        /** Just turned off. */
        OFF,

        /** Just set to ring again. */
        SET
    }

    interface Actions {
        /** The button at the bottom: "Turn off", or "Close" once it's quiet. */
        void close();

        /** False when that's past the event's own time. */
        boolean ringAgain(int minutes);
    }

    private static final int WHITE = 0xFFFFFFFF;
    private static final int SOFT = 0xFFD6CEF5;
    private static final int PINK = 0xFFFFA9D3;
    private static final int INK = 0xFF1E1B3A;
    private static final int GLASS = 0x1FFFFFFF;

    final AlarmStore.Alarm alarm;
    final State state;

    private final Activity activity;
    private final Look look;
    private final Actions actions;

    private TextView clock;
    private TextView starts;
    private TextView length;
    private TextView less;
    private TextView more;
    private TextView limit;
    private TextView again;
    private LinearLayout chips;
    private View[] choosing;

    private int minutes;
    private int max = -1;
    private int[] picks = new int[0];

    /** {@code minutes}: what was chosen before (0: nothing yet). */
    AlarmScreen(Activity activity, AlarmStore.Alarm alarm, State state, int minutes, Actions actions) {
        this.activity = activity;
        this.look = new Look(activity);
        this.alarm = alarm;
        this.state = state;
        this.minutes = minutes;
        this.actions = actions;
    }

    int minutes() {
        return minutes;
    }

    String label() {
        switch (state) {
            case RINGING:
                return "Alarm";
            case MISSED:
                return "Missed alarm, " + AlarmRules.clock(alarm.since(), h24());
            case SET:
                return "Rings again at " + AlarmRules.clockFrom(System.currentTimeMillis(), alarm.at(), h24());
            default:
                return "Alarm is off";
        }
    }

    View build() {
        TextView label = look.text(label(), state == State.SET ? 20 : 16, PINK, Look.BOLD);
        // A sideways phone: what it's for has to be in sight at once.
        boolean low = activity.getResources().getDisplayMetrics().heightPixels < look.dp(480);
        clock = look.heading("", low ? 36 : 60, WHITE);
        clock.setIncludeFontPadding(false);

        TextView emoji = look.emoji(alarm.text("emoji"), 50);
        FrameLayout circle = new FrameLayout(activity);
        circle.setBackground(new GradientDrawable(
                GradientDrawable.Orientation.LEFT_RIGHT, new int[] {0xFFFF8CC6, 0xFFFFA9D3}));
        ((GradientDrawable) circle.getBackground()).setShape(GradientDrawable.OVAL);
        circle.addView(emoji, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT, Gravity.CENTER));
        FrameLayout halo = new FrameLayout(activity);
        halo.addView(circle, new FrameLayout.LayoutParams(look.dp(100), look.dp(100), Gravity.CENTER));
        if (state == State.RINGING) halo.setBackground(new Rings(halo));

        TextView title = look.heading((low ? alarm.text("emoji") + " " : "") + alarm.text("title"), 28, WHITE);
        starts = look.text("", 18, WHITE, Look.BOLD);
        TextView detail = look.text(alarm.text("detail"), 16, SOFT, Look.SEMI_BOLD);

        LinearLayout words = column();
        words.setGravity(Gravity.CENTER);
        words.addView(label, look.row(0));
        words.addView(clock, look.row(2));
        if (!low) words.addView(halo, new LinearLayout.LayoutParams(look.dp(152), look.dp(152)));
        words.addView(title, look.row(0));
        words.addView(starts, look.row(6));
        words.addView(detail, look.row(6));

        LinearLayout all = column();
        all.setPadding(look.dp(24), look.dp(low ? 8 : 24), look.dp(24), look.dp(12));
        all.addView(words, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1));
        View chooser = chooser();
        if (state != State.SET) all.addView(chooser, look.row(22));

        // Scrolls when large text or a sideways phone leaves too little room;
        // the button that turns it off stays put.
        ScrollView scroll = new ScrollView(activity);
        scroll.setFillViewport(true);
        scroll.setVerticalScrollBarEnabled(false);
        scroll.addView(all);

        TextView off = look.button(state == State.RINGING ? "Turn off" : "Close", 19, INK, WHITE, actions::close);
        off.setMinHeight(look.dp(64));
        LinearLayout.LayoutParams bottom = look.row(8);
        bottom.setMargins(look.dp(24), look.dp(8), look.dp(24), look.dp(20));

        LinearLayout page = column();
        page.addView(scroll, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1));
        page.addView(off, bottom);

        FrameLayout root = new FrameLayout(activity);
        root.setBackground(new GradientDrawable(
                GradientDrawable.Orientation.TOP_BOTTOM, new int[] {0xFF3A2784, 0xFF1A1238}));
        // Keeps clear of the status and navigation bars.
        root.setFitsSystemWindows(true);
        int width = Math.min(activity.getResources().getDisplayMetrics().widthPixels, look.dp(460));
        root.addView(page, new FrameLayout.LayoutParams(
                width, ViewGroup.LayoutParams.MATCH_PARENT, Gravity.CENTER_HORIZONTAL));
        tick(System.currentTimeMillis());
        return root;
    }

    /** "Ring again in 10 min", by the chips or by the minute. */
    private View chooser() {
        TextView heading = look.text("Ring again in", 15, SOFT, Look.BOLD);

        less = look.button("−", 28, WHITE, GLASS, () -> choose(AlarmRules.less(minutes)));
        less.setContentDescription("Sooner");
        more = look.button("+", 28, WHITE, GLASS, () -> choose(AlarmRules.more(minutes, max)));
        more.setContentDescription("Later");
        length = look.heading("", 28, WHITE);
        length.setAccessibilityLiveRegion(View.ACCESSIBILITY_LIVE_REGION_POLITE);
        LinearLayout stepper = new LinearLayout(activity);
        stepper.setGravity(Gravity.CENTER_VERTICAL);
        stepper.addView(less, new LinearLayout.LayoutParams(look.dp(56), look.dp(56)));
        stepper.addView(length, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1));
        stepper.addView(more, new LinearLayout.LayoutParams(look.dp(56), look.dp(56)));

        chips = new LinearLayout(activity);
        again = look.button("", 17, WHITE, Look.VIOLET, this::ringAgain);
        limit = look.text("", 14, SOFT, Look.SEMI_BOLD);

        LinearLayout panel = column();
        panel.setBackground(look.shape(GLASS, look.dp(28)));
        panel.setPadding(look.dp(16), look.dp(16), look.dp(16), look.dp(16));
        panel.addView(heading, look.row(0));
        panel.addView(stepper, look.row(6));
        panel.addView(chips, look.row(10));
        panel.addView(again, look.row(12));
        panel.addView(limit, look.row(10));
        choosing = new View[] {heading, stepper, again};
        return panel;
    }

    private boolean h24() {
        return DateFormat.is24HourFormat(activity);
    }

    /** Keeps the times true while it's open. */
    void tick(long now) {
        set(clock, AlarmRules.clock(now, h24()));
        set(starts, AlarmRules.starts(now, alarm.begins(), alarm.allDay(), h24()));
        int max = AlarmRules.maxMinutes(now, alarm.until());
        if (max != this.max) {
            this.max = max;
            for (View v : choosing) v.setVisibility(max == 0 ? View.GONE : View.VISIBLE);
            // One alone says no more than what's chosen above it.
            chips.setVisibility(AlarmRules.picks(max).length < 2 ? View.GONE : View.VISIBLE);
            ((LinearLayout.LayoutParams) limit.getLayoutParams()).topMargin = max == 0 ? 0 : look.dp(10);
            if (minutes == 0) minutes = AlarmRules.usual(max);
            minutes = Math.min(minutes, max);
            int[] picks = AlarmRules.picks(max);
            if (!Arrays.equals(picks, this.picks)) {
                this.picks = picks;
                chips.removeAllViews();
                for (int i = 0; i < picks.length; i++) {
                    int m = picks[i];
                    LinearLayout.LayoutParams p =
                            new LinearLayout.LayoutParams(0, look.dp(48), 1);
                    if (i > 0) p.leftMargin = look.dp(8);
                    TextView chip = look.button(AlarmRules.length(m), 15, WHITE, GLASS, () -> choose(m));
                    chip.setMinHeight(0);
                    chip.setMaxLines(1);
                    chip.setPadding(look.dp(8), 0, look.dp(8), 0);
                    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                        // Large text shrinks to fit rather than being cut off.
                        chip.setAutoSizeTextTypeUniformWithConfiguration(
                                8, 15, 1, TypedValue.COMPLEX_UNIT_SP);
                    }
                    chips.addView(chip, p);
                }
            }
        }
        set(limit, AlarmRules.limit(now, alarm.until(), alarm.allDay(), h24()));
        show(now);
    }

    private void choose(int minutes) {
        this.minutes = minutes;
        show(System.currentTimeMillis());
    }

    private void show(long now) {
        if (max == 0) return;
        set(length, AlarmRules.length(minutes));
        set(again, "Ring again at " + AlarmRules.clockFrom(now, AlarmRules.ringsAt(now, minutes), h24()));
        enable(less, minutes > 1);
        enable(more, minutes < max);
        for (int i = 0; i < picks.length; i++) {
            TextView chip = (TextView) chips.getChildAt(i);
            boolean on = picks[i] == minutes;
            if (chip.isSelected() == on && chip.getTag() != null) continue;
            chip.setTag(on);
            chip.setSelected(on);
            chip.setTextColor(on ? INK : WHITE);
            chip.setBackground(look.ripple(on ? PINK : GLASS, look.dp(24)));
        }
    }

    private void ringAgain() {
        // Checked again as it's set: this may have been open for a while.
        if (actions.ringAgain(minutes)) return;
        max = -1;
        tick(System.currentTimeMillis());
    }

    private static void enable(View v, boolean on) {
        v.setEnabled(on);
        v.setAlpha(on ? 1 : 0.35f);
    }

    /** Only when it changed: a screen reader reads it out again otherwise. */
    private static void set(TextView t, String value) {
        if (!value.contentEquals(t.getText())) t.setText(value);
    }

    private LinearLayout column() {
        LinearLayout c = new LinearLayout(activity);
        c.setOrientation(LinearLayout.VERTICAL);
        return c;
    }

    /**
     * Rings spreading from behind the emoji. Drawn, not a moving view: those
     * tell accessibility services something changed on every frame.
     */
    private static final class Rings extends Drawable {
        private static final int COUNT = 2;

        private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final ValueAnimator beat = ValueAnimator.ofFloat(0, 1);

        Rings(View on) {
            paint.setColor(PINK);
            beat.setDuration(2000);
            beat.setInterpolator(new LinearInterpolator());
            beat.setRepeatCount(ValueAnimator.INFINITE);
            beat.addUpdateListener(a -> invalidateSelf());
            on.addOnAttachStateChangeListener(new View.OnAttachStateChangeListener() {
                @Override
                public void onViewAttachedToWindow(View v) {
                    beat.start();
                }

                @Override
                public void onViewDetachedFromWindow(View v) {
                    beat.cancel();
                }
            });
        }

        @Override
        public void draw(Canvas canvas) {
            float full = getBounds().width() / 2f;
            for (int i = 0; i < COUNT; i++) {
                float at = ((float) beat.getAnimatedValue() + (float) i / COUNT) % 1;
                paint.setAlpha(Math.round(90 * (1 - at)));
                canvas.drawCircle(getBounds().exactCenterX(), getBounds().exactCenterY(),
                        full * (0.62f + 0.38f * at), paint);
            }
        }

        @Override
        public void setAlpha(int alpha) {}

        @Override
        public void setColorFilter(ColorFilter filter) {}

        @SuppressWarnings("deprecation")
        @Override
        public int getOpacity() {
            return PixelFormat.TRANSLUCENT;
        }
    }
}
