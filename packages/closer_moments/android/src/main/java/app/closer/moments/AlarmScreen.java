package app.closer.moments;

import android.app.Activity;
import android.graphics.drawable.GradientDrawable;
import android.os.Build;
import android.text.SpannableString;
import android.text.Spanned;
import android.text.TextUtils;
import android.text.format.DateFormat;
import android.text.style.RelativeSizeSpan;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import java.util.Arrays;

/**
 * A ringing alarm, like the phone's own: what it's for, Words.of("Turn off"), and when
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
        /** The button at the bottom: Words.of("Turn off"), or Words.of("Close") once it's quiet. */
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
    private View panel;
    private AlarmArt art;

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
                return Words.of("Alarm");
            case MISSED:
                return Words.of("Missed alarm, %s", AlarmRules.clock(alarm.since(), h24()));
            case SET:
                return Words.of("Rings again at %s",
                        AlarmRules.clockFrom(System.currentTimeMillis(), alarm.at(), h24()));
            default:
                return Words.of("Alarm is off");
        }
    }

    View build() {
        boolean ringing = state == State.RINGING;
        TextView label = look.text(label(), state == State.SET ? 20 : 17, PINK, Look.BOLD);
        boolean choices = state != State.SET && AlarmRules.maxMinutes(System.currentTimeMillis(), alarm.until()) > 0;
        // What it's for, and ringing again, have to be in sight at once: with
        // less height the picture goes beside the time, and both get smaller.
        int height = activity.getResources().getDisplayMetrics().heightPixels;
        boolean compact = height < look.dp(480) || choices && height < look.dp(720);
        boolean beside = compact || choices && height < look.dp(880);
        clock = look.heading("", 0, WHITE);
        // Big already: it doesn't grow with large text, so it always fits.
        clock.setTextSize(TypedValue.COMPLEX_UNIT_DIP, compact ? 48 : beside ? 60 : 84);
        clock.setIncludeFontPadding(false);
        clock.setMaxLines(1);

        View picture = new View(activity);
        art = new AlarmArt(picture, ringing);
        picture.setBackground(art);

        LinearLayout words = column();
        words.setGravity(Gravity.CENTER);
        words.addView(label, look.row(0));
        if (beside) {
            LinearLayout both = new LinearLayout(activity);
            both.setGravity(Gravity.CENTER);
            int size = look.dp(compact ? 72 : 104);
            both.addView(picture, new LinearLayout.LayoutParams(size, size));
            LinearLayout.LayoutParams p = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            p.leftMargin = look.dp(10);
            both.addView(clock, p);
            words.addView(both, look.row(0));
        } else {
            // Smaller where the choices for ringing again need the room.
            int size = look.dp(choices ? 136 : 240);
            LinearLayout.LayoutParams p = new LinearLayout.LayoutParams(size, size);
            p.topMargin = look.dp(choices ? 0 : 16);
            words.addView(clock, look.row(4));
            words.addView(picture, p);
        }

        LinearLayout all = column();
        all.setPadding(look.dp(24), look.dp(beside ? 8 : 24), look.dp(24), look.dp(12));
        all.addView(words, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1));
        all.addView(event(choices), look.row(beside ? 8 : 14));
        panel = chooser(compact);
        if (state != State.SET) all.addView(panel, look.row(12));

        // Scrolls when large text or a sideways phone leaves too little room;
        // the button that turns it off stays put.
        ScrollView scroll = new ScrollView(activity);
        scroll.setFillViewport(true);
        scroll.setVerticalScrollBarEnabled(false);
        scroll.addView(all);

        View off = ringing
                ? new SlideButton(activity, look, Words.of("Slide to turn off"), Words.of("Turn off"), actions::close)
                : look.button(Words.of("Close"), 19, INK, WHITE, actions::close);
        off.setMinimumHeight(look.dp(72));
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

    /** What it rings for: its emoji, name, how soon, and when and where. */
    private View event(boolean choices) {
        FrameLayout tile = new FrameLayout(activity);
        tile.setBackground(look.shape(GLASS, look.dp(18)));
        tile.addView(look.emoji(alarm.text("emoji"), 26), new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT, Gravity.CENTER));

        TextView title = look.heading(alarm.text("title"), 22, WHITE);
        if (choices) {
            // A long name mustn't push them out of sight.
            title.setMaxLines(2);
            title.setEllipsize(TextUtils.TruncateAt.END);
        }
        starts = look.text("", 16, PINK, Look.BOLD);
        TextView detail = look.text(alarm.text("detail"), 15, SOFT, Look.SEMI_BOLD);
        LinearLayout words = column();
        for (TextView t : new TextView[] {title, starts, detail}) {
            t.setGravity(Gravity.START);
            words.addView(t, look.row(t == title ? 0 : 2));
        }

        LinearLayout card = new LinearLayout(activity);
        card.setGravity(Gravity.CENTER_VERTICAL);
        card.setBackground(look.shape(GLASS, look.dp(28)));
        card.setPadding(look.dp(16), look.dp(14), look.dp(16), look.dp(14));
        card.addView(tile, new LinearLayout.LayoutParams(look.dp(56), look.dp(56)));
        LinearLayout.LayoutParams rest =
                new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1);
        rest.leftMargin = look.dp(14);
        card.addView(words, rest);
        return card;
    }

    /** "Ring again in 10 min", by the chips or by the minute. */
    private View chooser(boolean compact) {
        TextView heading = look.text(Words.of("Ring again in"), 15, SOFT, Look.BOLD);

        less = look.button("−", 28, WHITE, GLASS, () -> choose(AlarmRules.less(minutes)));
        less.setContentDescription(Words.of("Sooner"));
        more = look.button("+", 28, WHITE, GLASS, () -> choose(AlarmRules.more(minutes, max)));
        more.setContentDescription(Words.of("Later"));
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

        LinearLayout box = column();
        box.setBackground(look.shape(GLASS, look.dp(28)));
        box.setPadding(look.dp(16), look.dp(16), look.dp(16), look.dp(16));
        // The button says it too, and "+" stops at the limit.
        if (!compact) box.addView(heading, look.row(0));
        box.addView(stepper, look.row(compact ? 0 : 6));
        box.addView(chips, look.row(10));
        box.addView(again, look.row(12));
        if (!compact) box.addView(limit, look.row(10));
        return box;
    }

    private boolean h24() {
        return DateFormat.is24HourFormat(activity);
    }

    /** Keeps the times true while it's open. */
    void tick(long now) {
        setClock(AlarmRules.clock(now, h24()));
        art.setTime(now);
        set(starts, AlarmRules.starts(now, alarm.begins(), alarm.allDay(), h24()));
        int max = AlarmRules.maxMinutes(now, alarm.until());
        if (max != this.max) {
            this.max = max;
            // At its own time there's nothing left to put off.
            panel.setVisibility(max == 0 ? View.GONE : View.VISIBLE);
            // One alone says no more than what's chosen above it.
            chips.setVisibility(AlarmRules.picks(max).length < 2 ? View.GONE : View.VISIBLE);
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

    /** "8:44 PM", with the PM small beside it. */
    private void setClock(String time) {
        if (time.contentEquals(clock.getText())) return;
        SpannableString s = new SpannableString(time);
        int space = time.indexOf(' ');
        if (space > 0) {
            s.setSpan(new RelativeSizeSpan(0.36f), space, time.length(), Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
        }
        clock.setText(s);
    }

    private void choose(int minutes) {
        this.minutes = minutes;
        show(System.currentTimeMillis());
    }

    private void show(long now) {
        if (max == 0) return;
        set(length, AlarmRules.length(minutes));
        set(again, Words.of("Ring again at %s",
                AlarmRules.clockFrom(now, AlarmRules.ringsAt(now, minutes), h24())));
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
}
