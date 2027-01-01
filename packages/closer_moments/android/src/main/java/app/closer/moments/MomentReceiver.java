package app.closer.moments;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;

/** An event's moment or alarm, the buttons on its notification, and the times Android drops alarms. */
public class MomentReceiver extends BroadcastReceiver {
    static final String CHECK = "app.closer.moments.CHECK";
    static final String CHECK_ALARMS = "app.closer.moments.CHECK_ALARMS";
    static final String CHECK_RINGING = "app.closer.moments.CHECK_RINGING";

    /** The stand-in notification was swiped away: seen. */
    static final String SWIPED = "app.closer.moments.SWIPED";

    static final String ALARM_STOP = "app.closer.moments.ALARM_STOP";
    static final String ALARM_LATER = "app.closer.moments.ALARM_LATER";
    static final String ALARM_SILENCED = "app.closer.moments.ALARM_SILENCED";
    static final String KEY = "key";
    static final String MINUTES = "minutes";

    @Override
    public void onReceive(Context context, Intent intent) {
        Words.load(context);
        String action = intent.getAction() == null ? "" : intent.getAction();
        String key = intent.getStringExtra(KEY);
        switch (action) {
            case SWIPED:
                Moments.answer(context, key);
                return;
            case ALARM_STOP:
                Alarms.stop(context, key);
                return;
            case ALARM_LATER:
                Alarms.putOff(context, key, intent.getIntExtra(MINUTES, 0));
                return;
            case ALARM_SILENCED:
                Alarms.silenced(context, key);
                return;
            case CHECK:
            case CHECK_ALARMS:
            case CHECK_RINGING:
                check(context);
                return;
            default:
                check(context);
                // A restart took the notifications too.
                Alarms.changed(context);
        }
    }

    private void check(Context context) {
        PendingResult result = goAsync();
        Moments.check(context, result::finish);
    }
}
