package app.closer.moments;

import android.content.Context;
import android.content.SharedPreferences;

/** Contract with NotificationPreviews in Flutter. Read at display time, not
 * scheduling time, so a saved alarm cannot bypass a newer privacy choice. */
final class NotificationPrivacy {
    private static SharedPreferences prefs(Context context) {
        return context.getSharedPreferences("FlutterSharedPreferences", Context.MODE_PRIVATE);
    }

    static boolean hidden(Context context) {
        return !"full".equals(prefs(context).getString("flutter.notification_preview_v1", "full"));
    }

    static String body(Context context) {
        return prefs(context).getString("flutter.notification_preview_text_v1", "Open Duosy to see your notification.");
    }
}
