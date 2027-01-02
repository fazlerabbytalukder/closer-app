package app.closer.moments;

import android.app.Activity;
import android.app.ActivityManager;
import android.app.AlarmManager;
import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.provider.Settings;
import android.util.Log;

import java.util.List;

/** Opens the pop-ups and rings the alarms at their moment, and keeps the next one set. */
final class Moments {
    private static final String TAG = "CloserMoments";
    private static final String CHANNEL = "event_moments";
    private static final int NOTICE_ID = 0x4D4F4D;

    /** Long enough for the pop-up to appear, short enough for a receiver. */
    private static final long APPEAR_MS = 4000;

    private static final Handler MAIN = new Handler(Looper.getMainLooper());

    private Moments() {}

    static void set(Context context, List<MomentStore.Moment> moments) {
        synchronized (Moments.class) {
            new MomentStore(context).set(moments, System.currentTimeMillis());
        }
        if (new MomentStore(context).due(System.currentTimeMillis()).isEmpty()) cancelNotice(context);
        check(context, null);
    }

    static void answer(Context context, String key) {
        synchronized (Moments.class) {
            new MomentStore(context).answer(key);
        }
        cancelNotice(context);
        arm(context);
    }

    /**
     * Rings and opens what's due, and sets the alarm for what's next.
     * {@code done} runs once it's settled (a receiver has to stay alive until
     * then).
     */
    static void check(Context context, Runnable done) {
        Context app = context.getApplicationContext();
        boolean rings = Alarms.fire(app);
        boolean shows = false;
        synchronized (Moments.class) {
            long now = System.currentTimeMillis();
            MomentStore store = new MomentStore(app);
            List<MomentStore.Moment> due = store.due(now);
            if (!due.isEmpty() && store.shouldShow(due, now)) {
                store.markShown(due, now);
                shows = true;
            }
        }
        arm(app);
        if (!rings && !shows && !Alarms.isHidden(app)) {
            if (done != null) done.run();
            return;
        }
        open(app);
        boolean notice = shows;
        MAIN.postDelayed(() -> {
            // Not allowed to open by itself (yet): never lose it, say it the
            // only way left.
            if (!MomentActivity.isVisible()) {
                if (rings) Alarms.popUp(app);
                if (notice) notice(app);
            }
            if (done != null) done.run();
        }, APPEAR_MS);
    }

    static Intent popup(Context context) {
        return new Intent(context, MomentActivity.class).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
    }

    /** Opens the app on its calendar. */
    static Intent app(Context context) {
        return new Intent(Intent.ACTION_VIEW, Uri.parse("closer://moment"))
                .setPackage(context.getPackageName())
                .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
    }

    private static void open(Context context) {
        try {
            context.startActivity(popup(context));
        } catch (RuntimeException e) {
            Log.w(TAG, "pop-up not opened", e);
        }
    }

    private static void arm(Context context) {
        AlarmManager alarms = context.getSystemService(AlarmManager.class);
        PendingIntent check = PendingIntent.getBroadcast(
                context, 0, new Intent(context, MomentReceiver.class).setAction(MomentReceiver.CHECK),
                PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_IMMUTABLE);
        long next;
        synchronized (Moments.class) {
            next = new MomentStore(context).nextCheck(System.currentTimeMillis());
        }
        if (next == 0) {
            alarms.cancel(check);
            return;
        }
        // Not setAlarmClock: that puts an alarm icon in the status bar, and
        // nothing is going to ring.
        wakeAt(context, next, check);
    }

    static void wakeAt(Context context, long at, PendingIntent check) {
        AlarmManager alarms = context.getSystemService(AlarmManager.class);
        if (canBeExact(context)) {
            try {
                alarms.setExactAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, at, check);
                return;
            } catch (SecurityException e) {
                Log.w(TAG, "exact alarm refused", e);
            }
        }
        alarms.setAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, at, check);
    }

    // Permissions.

    static boolean canOpenOnTop(Context context) {
        return Settings.canDrawOverlays(context);
    }

    /**
     * Whether the user can allow it at all. Phones with little memory
     * (Android Go) refuse it to every app from Android 10 on: their settings
     * page only says so and closes.
     */
    static boolean canAskOnTop(Context context) {
        return Build.VERSION.SDK_INT < Build.VERSION_CODES.Q
                || !context.getSystemService(ActivityManager.class).isLowRamDevice();
    }

    static boolean canBeExact(Context context) {
        return Build.VERSION.SDK_INT < Build.VERSION_CODES.S
                || context.getSystemService(AlarmManager.class).canScheduleExactAlarms();
    }

    static boolean openOnTopSettings(Context context) {
        Uri app = Uri.parse("package:" + context.getPackageName());
        return tryStart(context, new Intent(Settings.ACTION_MANAGE_OVERLAY_PERMISSION, app))
                || tryStart(context, new Intent(Settings.ACTION_MANAGE_OVERLAY_PERMISSION))
                || tryStart(context, new Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS, app));
    }

    static boolean openExactSettings(Context context) {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.S) return false;
        Uri app = Uri.parse("package:" + context.getPackageName());
        return tryStart(context, new Intent(Settings.ACTION_REQUEST_SCHEDULE_EXACT_ALARM, app))
                || tryStart(context, new Intent(Settings.ACTION_REQUEST_SCHEDULE_EXACT_ALARM));
    }

    /**
     * From the app's own screen where there is one: the page then opens on top
     * of the app, and Back always returns to it. Phones differ in what they
     * throw for a page they lack, so anything means "try the next one".
     */
    private static boolean tryStart(Context context, Intent intent) {
        try {
            if (!(context instanceof Activity)) intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            context.startActivity(intent);
            return true;
        } catch (RuntimeException e) {
            Log.w(TAG, "settings page not opened: " + intent.getAction(), e);
            return false;
        }
    }

    // The silent notification that stands in when the pop-up can't open.

    private static void notice(Context context) {
        List<MomentStore.Moment> due = new MomentStore(context).due(System.currentTimeMillis());
        if (due.isEmpty()) return;
        MomentStore.Moment m = due.get(due.size() - 1);
        NotificationManager nm = context.getSystemService(NotificationManager.class);
        Notification.Builder b;
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            NotificationChannel channel =
                    new NotificationChannel(CHANNEL, Words.of("Event pop-ups"), NotificationManager.IMPORTANCE_HIGH);
            channel.setDescription(Words.of("When an event begins, if Duosy can't open over other apps"));
            channel.setSound(null, null);
            channel.enableVibration(false);
            nm.createNotificationChannel(channel);
            b = new Notification.Builder(context, CHANNEL);
        } else {
            b = new Notification.Builder(context).setPriority(Notification.PRIORITY_HIGH);
        }
        nm.notify(NOTICE_ID, b
                .setSmallIcon(icon(context))
                .setColor(0xFF6A3DF0)
                .setContentTitle(NotificationPrivacy.hidden(context) ? "Duosy" : m.text("emoji") + " " + m.text("title"))
                .setContentText(NotificationPrivacy.hidden(context) ? NotificationPrivacy.body(context) : m.text("headline") + " · " + m.text("detail"))
                .setCategory(Notification.CATEGORY_EVENT)
                .setVisibility(Notification.VISIBILITY_PRIVATE)
                .setOnlyAlertOnce(true)
                .setAutoCancel(true)
                .setContentIntent(PendingIntent.getActivity(
                        context, 0, popup(context), PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_IMMUTABLE))
                .setDeleteIntent(PendingIntent.getBroadcast(
                        context, 1,
                        new Intent(context, MomentReceiver.class)
                                .setAction(MomentReceiver.SWIPED).putExtra(MomentReceiver.KEY, m.key()),
                        PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_IMMUTABLE))
                .build());
    }

    static int icon(Context context) {
        int icon = context.getResources().getIdentifier("ic_stat_closer", "drawable", context.getPackageName());
        return icon != 0 ? icon : context.getApplicationInfo().icon;
    }

    static void cancelNotice(Context context) {
        context.getSystemService(NotificationManager.class).cancel(NOTICE_ID);
    }
}
