package app.closer.moments;

import android.annotation.SuppressLint;
import android.app.NotificationManager;
import android.content.Context;
import android.media.MediaPlayer;
import android.os.Build;
import android.os.VibrationEffect;
import android.os.Vibrator;
import android.util.Log;

import java.io.IOException;

/**
 * The alarm's sound from the alarm screen itself, for a phone where the
 * app's notifications (which make it otherwise) are off.
 */
final class AlarmSound {
    private final Context context;
    private MediaPlayer player;

    AlarmSound(Context context) {
        this.context = context;
    }

    @SuppressLint("MissingPermission") // VIBRATE, in the manifest.
    void play(boolean on) {
        Vibrator vibrator = context.getSystemService(Vibrator.class);
        if (!on || context.getSystemService(NotificationManager.class).areNotificationsEnabled()) {
            if (player == null) return;
            player.release();
            player = null;
            vibrator.cancel();
            return;
        }
        if (player != null) return;
        player = new MediaPlayer();
        try {
            player.setAudioAttributes(Alarms.AUDIO);
            player.setDataSource(context, Alarms.SOUND);
            player.setLooping(true);
            player.prepare();
            player.start();
        } catch (IOException | RuntimeException e) {
            Log.w("CloserAlarms", "no alarm sound", e);
        }
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            vibrator.vibrate(VibrationEffect.createWaveform(Alarms.VIBRATION, 1), Alarms.AUDIO);
        } else {
            vibrator.vibrate(Alarms.VIBRATION, 1, Alarms.AUDIO);
        }
    }
}
