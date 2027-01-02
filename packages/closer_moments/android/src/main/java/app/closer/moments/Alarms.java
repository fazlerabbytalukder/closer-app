package app.closer.moments;

import android.app.AlarmManager;
import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.media.AudioAttributes;
import android.net.Uri;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.os.PowerManager;
import android.provider.Settings;
import android.service.notification.StatusBarNotification;
import android.text.format.DateFormat;
import android.util.Log;

import java.util.List;

/**
 * Rings the alarms: the alarm screen ({@link AlarmScreen}) opens over the
 * lock screen, and a notification makes the sound. Android plays it, so it
 * keeps ringing whatever happens to the app's process, and it can be turned
 * off or put off from there too when the screen isn't allowed to open.
 */
final class Alarms {
    private static final String TAG = "CloserAlarms";

    /** Pops up at the top of the screen: when the alarm screen can't open. */
    private static final String CHANNEL = "event_alarms";

    /** The same sound without popping up over the alarm screen. */
    private static final String CHANNEL_SCREEN = "event_alarms_screen";
    private static final String CHANNEL_LATER = "event_alarms_later";

    /** While it rings with its screen out of sight, the screen comes back this often. */
    private static final long BACK_MS = 30_000;

    private static final int RING_ID = 0x414C41;
    private static final int LATER_ID = 0x414C42;
    private static final String MOMENT = "moment";

    static final Uri SOUND = Settings.System.DEFAULT_ALARM_ALERT_URI;
    static final AudioAttributes AUDIO = new AudioAttributes.Builder()
            .setUsage(AudioAttributes.USAGE_ALARM)
            .setContentType(AudioAttributes.CONTENT_TYPE_SONIFICATION)
            .build();
    static final long[] VIBRATION = {0, 800, 600, 800, 600};

    private Alarms() {}

    static void set(Context context, List<AlarmStore.Alarm> events) {
        synchronized (Moments.class) {
            new AlarmStore(context).set(events, System.currentTimeMillis());
        }
        Moments.check(context, null);
        changed(context);
    }

    /** Starts what's due. Whether anything began to ring. */
    static boolean fire(Context context) {
        boolean began;
        synchronized (Moments.class) {
            began = new AlarmStore(context).fire(System.currentTimeMillis());
        }
        if (began) {
            ring(context, Moments.canOpenOnTop(context));
            later(context);
        }
        arm(context);
        return began;
    }

    /**
     * The screen went out of sight. Not with the power button, but with Home:
     * the buttons pop up at the top, until it comes back.
     */
    static void left(Context context) {
        // Not at once: opening over the lock screen may stop and start it.
        new Handler(Looper.getMainLooper()).postDelayed(() -> {
            if (isHidden(context) && context.getSystemService(PowerManager.class).isInteractive()) popUp(context);
        }, 1000);
    }

    /** One is ringing and its screen isn't there (Home, or Android closed the app). */
    static boolean isHidden(Context context) {
        return !MomentActivity.isVisible() && !new AlarmStore(context).ringing(System.currentTimeMillis()).isEmpty();
    }

    /**
     * The screen was allowed to open and didn't (some phones have a switch of
     * their own): say it at the top of whatever is on.
     */
    static void popUp(Context context) {
        if (Moments.canOpenOnTop(context)) ring(context, false);
    }

    static void stop(Context context, String moment) {
        AlarmStore.Alarm alarm;
        synchronized (Moments.class) {
            AlarmStore store = new AlarmStore(context);
            alarm = store.active(moment);
            store.stop(moment);
        }
        // It rang as the event began: that's its pop-up answered too.
        if (alarm != null && alarm.begins() <= System.currentTimeMillis()) Moments.answer(context, moment);
        changed(context);
    }

    /** False when that's past the event's own time: nothing changes then. */
    static boolean putOff(Context context, AlarmStore.Alarm alarm, int minutes) {
        boolean ok;
        synchronized (Moments.class) {
            ok = new AlarmStore(context).putOff(alarm, minutes, System.currentTimeMillis());
        }
        if (ok) changed(context);
        return ok;
    }

    /** From the notification's button. */
    static void putOff(Context context, String moment, int minutes) {
        AlarmStore.Alarm alarm = new AlarmStore(context).active(moment);
        if (alarm == null || putOff(context, alarm, minutes)) return;
        // Tapped too late for that long: as much as is left, or off.
        int left = AlarmRules.maxMinutes(System.currentTimeMillis(), alarm.until());
        if (left == 0 || !putOff(context, alarm, left)) stop(context, moment);
    }

    /** Its notification is gone: swiped away (off), or it rang its time out (missed). */
    static void silenced(Context context, String moment) {
        AlarmStore.Alarm alarm = new AlarmStore(context).active(moment);
        // Near the end counts as the end: the two clocks aren't in step.
        if (alarm != null && alarm.isRinging(System.currentTimeMillis() + 5000)) stop(context, moment);
        else MomentActivity.refresh();
    }

    /** Brings the notifications, the screen and the next wake-up in line. */
    static void changed(Context context) {
        arm(context);
        List<AlarmStore.Alarm> ringing = new AlarmStore(context).ringing(System.currentTimeMillis());
        NotificationManager nm = context.getSystemService(NotificationManager.class);
        if (ringing.isEmpty()) nm.cancel(RING_ID);
        // Not again for the one that's sounding: that would start it over.
        else if (!isPosted(nm, ringing.get(0).moment())) ring(context, MomentActivity.isVisible());
        later(context);
        MomentActivity.refresh();
    }

    private static boolean isPosted(NotificationManager nm, String moment) {
        for (StatusBarNotification n : nm.getActiveNotifications()) {
            if (n.getId() == RING_ID && moment.equals(n.getNotification().extras.getString(MOMENT))) return true;
        }
        return false;
    }

    private static void arm(Context context) {
        AlarmManager alarms = context.getSystemService(AlarmManager.class);
        long now = System.currentTimeMillis();
        AlarmStore store = new AlarmStore(context);
        // Not as an alarm clock: the phone shows the time of the next one.
        PendingIntent back = check(context, MomentReceiver.CHECK_RINGING);
        if (store.ringing(now).isEmpty()) alarms.cancel(back);
        else Moments.wakeAt(context, now + BACK_MS, back);

        PendingIntent ring = check(context, MomentReceiver.CHECK_ALARMS);
        long next = store.next();
        if (next == 0) {
            alarms.cancel(ring);
            return;
        }
        if (Moments.canBeExact(context)) {
            try {
                alarms.setAlarmClock(new AlarmManager.AlarmClockInfo(next, openApp(context)), ring);
                return;
            } catch (SecurityException e) {
                Log.w(TAG, "exact alarm refused", e);
            }
        }
        alarms.setAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, next, ring);
    }

    private static PendingIntent check(Context context, String action) {
        return PendingIntent.getBroadcast(
                context, 0, new Intent(context, MomentReceiver.class).setAction(action),
                PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_IMMUTABLE);
    }

    private static PendingIntent openApp(Context context) {
        return PendingIntent.getActivity(
                context, 0, Moments.app(context), PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_IMMUTABLE);
    }

    // Notifications.

    /** {@code screen}: the alarm screen is there, so don't pop up over it. */
    private static void ring(Context context, boolean screen) {
        long now = System.currentTimeMillis();
        List<AlarmStore.Alarm> ringing = new AlarmStore(context).ringing(now);
        if (ringing.isEmpty()) return;
        AlarmStore.Alarm a = ringing.get(0);
        String detail = NotificationPrivacy.hidden(context) ? NotificationPrivacy.body(context) : a.text("detail");
        Notification.Builder b = builder(context, screen ? CHANNEL_SCREEN : CHANNEL, a)
                .setContentText(detail.replace("\n", " · "))
                .setStyle(new Notification.BigTextStyle().bigText(detail))
                .setCategory(Notification.CATEGORY_ALARM)
                .setContentIntent(PendingIntent.getActivity(
                        context, 0, Moments.popup(context),
                        PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_IMMUTABLE))
                .setDeleteIntent(action(context, MomentReceiver.ALARM_SILENCED, a, 0));
        b.getExtras().putString(MOMENT, a.moment());
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            b.setTimeoutAfter(Math.max(1, a.since() + AlarmStore.RING_MS - now));
        } else {
            b.setPriority(Notification.PRIORITY_MAX).setSound(SOUND, AUDIO).setVibrate(VIBRATION);
        }
        int minutes = AlarmRules.usual(AlarmRules.maxMinutes(now, a.until()));
        if (minutes > 0) {
            b.addAction(new Notification.Action.Builder(
                    null, Words.of("Ring again in %s", AlarmRules.length(minutes)),
                    action(context, MomentReceiver.ALARM_LATER, a, minutes)).build());
        }
        Notification n = b.build();
        // The sound repeats until it's dealt with.
        n.flags |= Notification.FLAG_INSISTENT;
        NotificationManager nm = context.getSystemService(NotificationManager.class);
        nm.cancel(RING_ID);
        nm.notify(RING_ID, n);
    }

    /** Silent, while one is put off: says when it rings again, and turns it off. */
    private static void later(Context context) {
        NotificationManager nm = context.getSystemService(NotificationManager.class);
        List<AlarmStore.Alarm> putOff = new AlarmStore(context).putOff();
        if (putOff.isEmpty()) {
            nm.cancel(LATER_ID);
            return;
        }
        AlarmStore.Alarm a = putOff.get(0);
        nm.notify(LATER_ID, builder(context, CHANNEL_LATER, a)
                .setContentText(NotificationPrivacy.hidden(context) ? NotificationPrivacy.body(context) : Words.of("Rings again at %s", AlarmRules.clockFrom(
                        System.currentTimeMillis(), a.at(), DateFormat.is24HourFormat(context))))
                .setContentIntent(openApp(context))
                .setOnlyAlertOnce(true)
                .build());
    }

    private static Notification.Builder builder(Context context, String channel, AlarmStore.Alarm a) {
        Notification.Builder b;
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            createChannels(context);
            b = new Notification.Builder(context, channel);
        } else {
            b = new Notification.Builder(context);
        }
        return b.setSmallIcon(Moments.icon(context))
                .setColor(0xFF6A3DF0)
                .setContentTitle(NotificationPrivacy.hidden(context) ? "Duosy" : "⏰ " + a.text("title"))
                .setVisibility(Notification.VISIBILITY_PRIVATE)
                .setOngoing(true)
                .addAction(new Notification.Action.Builder(
                        null, Words.of("Turn off"), action(context, MomentReceiver.ALARM_STOP, a, 0)).build());
    }

    private static PendingIntent action(Context context, String action, AlarmStore.Alarm a, int minutes) {
        Intent intent = new Intent(context, MomentReceiver.class)
                .setAction(action)
                // Told apart by it: extras alone don't make another PendingIntent.
                .setData(Uri.fromParts("moment", a.moment(), null))
                .putExtra(MomentReceiver.KEY, a.moment())
                .putExtra(MomentReceiver.MINUTES, minutes);
        return PendingIntent.getBroadcast(
                context, 0, intent, PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_IMMUTABLE);
    }

    private static void createChannels(Context context) {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return;
        NotificationChannel top = new NotificationChannel(
                CHANNEL, Words.of("Calendar alarms"), NotificationManager.IMPORTANCE_HIGH);
        top.setDescription(Words.of("Reminders you set to ring as an alarm"));
        NotificationChannel screen = new NotificationChannel(
                CHANNEL_SCREEN, Words.of("Calendar alarms, full screen"), NotificationManager.IMPORTANCE_DEFAULT);
        screen.setDescription(Words.of("The sound while the alarm is open on your screen"));
        NotificationManager nm = context.getSystemService(NotificationManager.class);
        for (NotificationChannel c : new NotificationChannel[] {top, screen}) {
            c.setSound(SOUND, AUDIO);
            c.enableVibration(true);
            c.setVibrationPattern(VIBRATION);
            c.setLockscreenVisibility(Notification.VISIBILITY_PUBLIC);
            nm.createNotificationChannel(c);
        }
        NotificationChannel later = new NotificationChannel(
                CHANNEL_LATER, Words.of("Calendar alarms ringing again"), NotificationManager.IMPORTANCE_LOW);
        later.setDescription(Words.of("While you’ve put an alarm off for a few minutes"));
        nm.createNotificationChannel(later);
    }
}
