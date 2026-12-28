package app.closer.moments;

import android.animation.ValueAnimator;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.PixelFormat;
import android.graphics.drawable.Drawable;
import android.view.View;
import android.view.animation.LinearInterpolator;

import java.util.Calendar;

/**
 * An alarm clock with two bells, showing the time it is. While it rings it
 * shakes, and rings spread from behind it. Drawn, not a moving view: those
 * tell accessibility services something changed on every frame.
 */
final class AlarmArt extends Drawable {
    private static final int RINGS = 2;
    private static final int PINK = 0xFFFF9CCB;
    private static final int DEEP_PINK = 0xFFE8609F;
    private static final int GOLD = 0xFFFFD166;
    private static final int INK = 0xFF1E1B3A;

    /** The part of each beat it shakes for; then it rests. */
    private static final float SHAKING = 0.6f;

    private final Paint fill = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint line = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final ValueAnimator beat = ValueAnimator.ofFloat(0, 1);
    private final boolean ringing;

    private int hour;
    private int minute;

    AlarmArt(View on, boolean ringing) {
        this.ringing = ringing;
        line.setStyle(Paint.Style.STROKE);
        line.setStrokeCap(Paint.Cap.ROUND);
        if (!ringing) return;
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

    void setTime(long at) {
        Calendar c = Calendar.getInstance();
        c.setTimeInMillis(at);
        int h = c.get(Calendar.HOUR);
        int m = c.get(Calendar.MINUTE);
        if (h == hour && m == minute) return;
        hour = h;
        minute = m;
        invalidateSelf();
    }

    @Override
    public void draw(Canvas canvas) {
        float t = ringing ? (float) beat.getAnimatedValue() : 0;
        float x = getBounds().exactCenterX();
        float y = getBounds().exactCenterY();
        float half = Math.min(getBounds().width(), getBounds().height()) / 2f;
        if (ringing) {
            fill.setColor(PINK);
            for (int i = 0; i < RINGS; i++) {
                float at = (t + (float) i / RINGS) % 1;
                fill.setAlpha(Math.round(70 * (1 - at)));
                canvas.drawCircle(x, y, half * (0.6f + 0.4f * at), fill);
            }
        }
        // Fades out, so it doesn't stop with a jerk.
        float shake = t < SHAKING
                ? (float) (Math.sin(t * Math.PI * 2 * 12) * Math.sin(t / SHAKING * Math.PI))
                : 0;
        canvas.save();
        canvas.translate(x, y);
        // The clock is drawn 100 wide, in the middle of the rings.
        canvas.scale(half * 1.34f / 100, half * 1.34f / 100);
        canvas.rotate(9 * shake);
        canvas.translate(-50, -52);
        clock(canvas, shake);
        canvas.restore();
    }

    private void clock(Canvas c, float shake) {
        stroke(DEEP_PINK, 7);
        c.drawLine(32, 80, 25, 92, line);
        c.drawLine(68, 80, 75, 92, line);

        // The hammer, between the bells.
        c.save();
        c.rotate(26 * shake, 50, 24);
        stroke(0xFFFFFFFF, 4);
        c.drawLine(50, 24, 50, 10, line);
        fill.setColor(0xFFFFFFFF);
        c.drawCircle(50, 9, 4.5f, fill);
        c.restore();

        for (int side = -1; side <= 1; side += 2) {
            c.save();
            c.rotate(40 * side, 50, 54);
            fill.setColor(GOLD);
            c.drawArc(35, 4, 65, 34, 180, 180, true, fill);
            c.drawCircle(50, 4, 3, fill);
            c.restore();
        }

        fill.setColor(PINK);
        c.drawCircle(50, 54, 35, fill);
        fill.setColor(0xFFFFFFFF);
        c.drawCircle(50, 54, 27, fill);

        stroke(0xFFD9CFF7, 2.6f);
        for (int i = 0; i < 12; i++) {
            c.save();
            c.rotate(30 * i, 50, 54);
            c.drawLine(50, 31, 50, i % 3 == 0 ? 35 : 32, line);
            c.restore();
        }
        hand(c, (hour + minute / 60f) * 30, 12, 5, INK);
        hand(c, minute * 6, 18, 3.6f, Look.VIOLET);
        fill.setColor(DEEP_PINK);
        c.drawCircle(50, 54, 3.6f, fill);
    }

    private void hand(Canvas c, float degrees, float length, float width, int color) {
        c.save();
        c.rotate(degrees, 50, 54);
        stroke(color, width);
        c.drawLine(50, 54, 50, 54 - length, line);
        c.restore();
    }

    private void stroke(int color, float width) {
        line.setColor(color);
        line.setStrokeWidth(width);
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
