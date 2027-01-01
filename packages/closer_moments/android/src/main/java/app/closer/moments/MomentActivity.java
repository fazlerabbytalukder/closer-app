package app.closer.moments;

import android.app.Activity;
import android.app.KeyguardManager;
import android.content.ActivityNotFoundException;
import android.content.Intent;
import android.content.res.Configuration;
import android.graphics.Color;
import android.graphics.drawable.GradientDrawable;
import android.media.AudioManager;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.view.accessibility.AccessibilityManager;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.window.OnBackInvokedDispatcher;

import java.util.List;

/**
 * What opens by itself over whatever is on screen, the lock screen included:
 * a ringing alarm ({@link AlarmScreen}), or the silent card at an event's
 * moment. Only their buttons close them for good (Home puts the card away for
 * a few minutes: see {@link MomentStore#markShown}).
 */
public class MomentActivity extends Activity {
    /** Keeps the screen lit this long, so it's noticed on a locked phone. */
    private static final long STAY_LIT_MS = 60_000;

    /** Later than this, the card says when the event began instead of "now". */
    private static final long LATE_MS = 10 * 60_000L;

    /** An alarm that was turned off can be set to ring again for this long. */
    private static final int OFF_MS = 20_000;
    private static final int SET_MS = 4_000;

    private static final long TICK_MS = 1000;

    /** The one on screen. */
    private static MomentActivity visible;

    private final Handler handler = new Handler(Looper.getMainLooper());
    private final Runnable letSleep =
            () -> getWindow().clearFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);
    private final Runnable tick = this::tick;
    private final Runnable closeAlarm = this::closeAlarm;
    private final AlarmSound sound = new AlarmSound(this);
    private final Look look = new Look(this);

    /** What's drawn now, to draw it again only when it changes. */
    private String shown = "";
    private AlarmScreen screen;

    /** Just turned off, or set to ring again; stays a moment. */
    private AlarmStore.Alarm after;
    private AlarmScreen.State afterState;

    /** Unlocking to open the app: nothing here may close meanwhile. */
    private boolean opening;

    static boolean isVisible() {
        return visible != null;
    }

    /** Something changed outside of it (the notification, the app). */
    static void refresh() {
        MomentActivity a = visible;
        if (a != null) a.handler.post(() -> {
            if (visible == a && !a.opening) a.render();
        });
    }

    @SuppressWarnings("deprecation")
    @Override
    protected void onCreate(Bundle saved) {
        super.onCreate(saved);
        Words.load(this);
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O_MR1) {
            getWindow().addFlags(WindowManager.LayoutParams.FLAG_SHOW_WHEN_LOCKED
                    | WindowManager.LayoutParams.FLAG_TURN_SCREEN_ON);
        }
        // Drawn behind the status and navigation bars, on every version.
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
            getWindow().setDecorFitsSystemWindows(false);
        } else {
            getWindow().getDecorView().setSystemUiVisibility(View.SYSTEM_UI_FLAG_LAYOUT_STABLE
                    | View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN | View.SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION);
        }
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            // Back does nothing: a stray swipe mustn't lose it.
            getOnBackInvokedDispatcher().registerOnBackInvokedCallback(
                    OnBackInvokedDispatcher.PRIORITY_DEFAULT, () -> {});
        }
        // The volume buttons set how loud the alarm is.
        setVolumeControlStream(AudioManager.STREAM_ALARM);
    }

    @Override
    protected void onNewIntent(Intent intent) {
        super.onNewIntent(intent);
        render();
    }

    @SuppressWarnings("deprecation")
    @Override
    public void onBackPressed() {
        // As above, before Android 13.
    }

    @Override
    protected void onStart() {
        super.onStart();
        visible = this;
        opening = false;
        Moments.cancelNotice(this);
        stayLit();
        // Answered, moved or deleted while this was out of sight.
        render();
        handler.postDelayed(tick, TICK_MS);
    }

    @Override
    protected void onStop() {
        if (visible == this) visible = null;
        handler.removeCallbacks(tick);
        handler.removeCallbacks(letSleep);
        sound.play(false);
        Alarms.left(getApplicationContext());
        super.onStop();
    }

    @Override
    protected void onDestroy() {
        handler.removeCallbacksAndMessages(null);
        super.onDestroy();
    }

    private void tick() {
        if (!opening) render();
        handler.postDelayed(tick, TICK_MS);
    }

    private void stayLit() {
        getWindow().addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);
        handler.removeCallbacks(letSleep);
        handler.postDelayed(letSleep, STAY_LIT_MS);
    }

    /**
     * Shows a ringing alarm, else the oldest event still waiting, or closes
     * when there's neither.
     */
    private void render() {
        long now = System.currentTimeMillis();
        List<AlarmStore.Alarm> alarms = new AlarmStore(this).onScreen(now);
        if (!alarms.isEmpty()) {
            after = null;
            handler.removeCallbacks(closeAlarm);
            AlarmStore.Alarm a = alarms.get(0);
            boolean ringing = a.isRinging(now);
            show(a, ringing ? AlarmScreen.State.RINGING : AlarmScreen.State.MISSED, now);
            sound.play(ringing);
            return;
        }
        sound.play(false);
        if (after != null) {
            show(after, afterState, now);
            return;
        }
        screen = null;
        List<MomentStore.Moment> due = new MomentStore(this).due(now);
        if (due.isEmpty()) {
            finishAndRemoveTask();
            return;
        }
        MomentStore.Moment m = due.get(0);
        String headline = m.text(now - m.at() > LATE_MS ? "lateHeadline" : "headline");
        if (!isNew(headline + m.json)) return;
        setTitle(headline + ", " + m.text("title"));
        setContentView(build(m, headline));
    }

    private boolean isNew(String what) {
        if (what.equals(shown)) return false;
        shown = what;
        return true;
    }

    // An alarm.

    private void show(AlarmStore.Alarm a, AlarmScreen.State state, long now) {
        if (state == AlarmScreen.State.RINGING) {
            // Lit for as long as it rings.
            stayLit();
        }
        if (!isNew(state + "" + a.json)) {
            screen.tick(now);
            return;
        }
        boolean same = screen != null && screen.alarm.moment().equals(a.moment());
        screen = new AlarmScreen(this, a, state, same ? screen.minutes() : 0, new AlarmScreen.Actions() {
            @Override
            public void close() {
                closeAlarm();
            }

            @Override
            public boolean ringAgain(int minutes) {
                if (!Alarms.putOff(MomentActivity.this, a, minutes)) return false;
                leave(new AlarmStore(MomentActivity.this).active(a.moment()), AlarmScreen.State.SET, SET_MS);
                return true;
            }
        });
        setContentView(screen.build());
        setTitle(screen.label() + ", " + a.text("title"));
    }

    private void closeAlarm() {
        handler.removeCallbacks(closeAlarm);
        if (screen == null) return;
        AlarmStore.Alarm a = screen.alarm;
        after = null;
        switch (screen.state) {
            case RINGING:
                Alarms.stop(this, a.moment());
                // It stays a moment, to set it to ring again from here.
                if (AlarmRules.maxMinutes(System.currentTimeMillis(), a.until()) > 0) {
                    leave(a, AlarmScreen.State.OFF, OFF_MS);
                    return;
                }
                break;
            case MISSED:
                Alarms.stop(this, a.moment());
                break;
            default:
        }
        render();
    }

    private void leave(AlarmStore.Alarm a, AlarmScreen.State state, int ms) {
        after = a;
        afterState = state;
        closeIn(ms);
        render();
    }

    private void closeIn(int ms) {
        handler.removeCallbacks(closeAlarm);
        int time = ms;
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            // Longer for whoever asked the phone for more time.
            time = getSystemService(AccessibilityManager.class).getRecommendedTimeoutMillis(
                    ms, AccessibilityManager.FLAG_CONTENT_TEXT | AccessibilityManager.FLAG_CONTENT_CONTROLS);
        }
        handler.postDelayed(closeAlarm, time);
    }

    @Override
    public void onUserInteraction() {
        super.onUserInteraction();
        // Choosing when: don't close on them.
        if (after != null && afterState == AlarmScreen.State.OFF) closeIn(OFF_MS);
    }

    // An event's moment.

    private void gotIt(MomentStore.Moment m) {
        Moments.answer(this, m.key());
        render();
    }

    private void openApp(MomentStore.Moment m) {
        Moments.answer(this, m.key());
        KeyguardManager keyguard = getSystemService(KeyguardManager.class);
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O && keyguard.isKeyguardLocked()) {
            opening = true;
            keyguard.requestDismissKeyguard(this, new KeyguardManager.KeyguardDismissCallback() {
                @Override
                public void onDismissSucceeded() {
                    startApp();
                }

                @Override
                public void onDismissCancelled() {
                    opening = false;
                    render();
                }

                @Override
                public void onDismissError() {
                    onDismissCancelled();
                }
            });
        } else {
            startApp();
        }
    }

    private void startApp() {
        opening = false;
        try {
            startActivity(Moments.app(this));
        } catch (ActivityNotFoundException e) {
            // The calendar is a tap away in the app.
        }
        render();
    }

    /** A card with a pink band, the emoji, a big title and a violet pill. */
    private View build(MomentStore.Moment m, String headline) {
        boolean dark = (getResources().getConfiguration().uiMode & Configuration.UI_MODE_NIGHT_MASK)
                == Configuration.UI_MODE_NIGHT_YES;
        int surface = dark ? 0xFF241F3F : Color.WHITE;
        int ink = dark ? 0xFFF5F1FF : 0xFF1E1B3A;
        int muted = dark ? 0xFFC3BCE0 : 0xFF5A5380;

        FrameLayout band = new FrameLayout(this);
        band.setBackground(new GradientDrawable(
                GradientDrawable.Orientation.LEFT_RIGHT, new int[] {0xFFFF8CC6, 0xFFFFA9D3}));
        FrameLayout.LayoutParams centre = new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT, Gravity.CENTER);
        centre.setMargins(0, look.dp(22), 0, look.dp(22));
        band.addView(look.emoji(m.text("emoji"), 64), centre);

        LinearLayout words = new LinearLayout(this);
        words.setOrientation(LinearLayout.VERTICAL);
        words.setPadding(look.dp(24), look.dp(22), look.dp(24), look.dp(14));
        words.addView(look.text(headline, 16, dark ? 0xFFFF9CC6 : 0xFFD6246E, Look.BOLD), look.row(0));
        words.addView(look.heading(m.text("title"), 26, ink), look.row(4));
        words.addView(look.text(m.text("detail"), 16, muted, Look.SEMI_BOLD), look.row(8));
        words.addView(look.button(Words.of("Got it"), 17, Color.WHITE, Look.VIOLET, () -> gotIt(m)), look.row(22));
        TextView open = look.button(Words.of("Open Duosy"), 17, dark ? 0xFFC6B6FF : Look.VIOLET, surface, () -> openApp(m));
        words.addView(open, look.row(4));

        LinearLayout card = new LinearLayout(this);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setBackground(look.shape(surface, look.dp(30)));
        card.setClipToOutline(true);
        card.addView(band, look.row(0));
        // Scrolls when large text or a sideways phone leaves too little room.
        card.addView(words, look.row(0));

        ScrollView scroll = new ScrollView(this);
        scroll.setFillViewport(true);
        scroll.setVerticalScrollBarEnabled(false);
        FrameLayout middle = new FrameLayout(this);
        int width = Math.min(getResources().getDisplayMetrics().widthPixels - look.dp(48), look.dp(380));
        FrameLayout.LayoutParams at = new FrameLayout.LayoutParams(
                width, ViewGroup.LayoutParams.WRAP_CONTENT, Gravity.CENTER);
        at.setMargins(0, look.dp(48), 0, look.dp(48));
        middle.addView(card, at);
        scroll.addView(middle);
        // Dims what's behind, and takes the taps meant for it.
        scroll.setBackgroundColor(0xB3140F2B);
        return scroll;
    }

    @Override
    public void onConfigurationChanged(Configuration config) {
        super.onConfigurationChanged(config);
        shown = "";
        if (!opening) render();
    }
}
