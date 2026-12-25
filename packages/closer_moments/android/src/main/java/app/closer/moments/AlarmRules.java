package app.closer.moments;

import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Date;
import java.util.Locale;

/** When an alarm may ring again, and how times read. Plain Java, no Android. */
final class AlarmRules {
    static final long MINUTE_MS = 60_000L;
    private static final int HOUR = 60;

    /** The longest it can be put off in one go. */
    static final int MAX_MINUTES = 24 * HOUR;

    private AlarmRules() {}

    /** Counted from the nearest whole minute, so it rings as a clock shows it. */
    static long ringsAt(long now, int minutes) {
        return (now + MINUTE_MS / 2) / MINUTE_MS * MINUTE_MS + minutes * MINUTE_MS;
    }

    /**
     * The most minutes it can be put off: never past {@code until}, the
     * event's own time. 0 when it can't ring again.
     */
    static int maxMinutes(long now, long until) {
        long max = (until - ringsAt(now, 0)) / MINUTE_MS;
        return (int) Math.max(0, Math.min(max, MAX_MINUTES));
    }

    static boolean allowed(long now, int minutes, long until) {
        return minutes >= 1 && minutes <= maxMinutes(now, until);
    }

    /** Up to four quick picks that fit in {@code max}. */
    static int[] picks(int max) {
        int[] all = max >= 3 * HOUR ? new int[] {10, 30, HOUR, 3 * HOUR}
                : max >= HOUR ? new int[] {5, 10, 30, HOUR}
                : new int[] {5, 10, 15, 30};
        int n = 0;
        while (n < all.length && all[n] <= max) n++;
        int[] out = new int[n];
        System.arraycopy(all, 0, out, 0, n);
        return out;
    }

    /** What's chosen to begin with. */
    static int usual(int max) {
        return max >= 10 ? 10 : max >= 5 ? 5 : max;
    }

    /** One tap on "+": by the minute at first, then in bigger steps. */
    static int more(int minutes, int max) {
        int step = minutes < 10 ? 1 : minutes < HOUR ? 5 : 15;
        return Math.min((minutes / step + 1) * step, max);
    }

    /** One tap on "−". */
    static int less(int minutes) {
        int step = minutes <= 10 ? 1 : minutes <= HOUR ? 5 : 15;
        return Math.max((minutes - 1) / step * step, 1);
    }

    /** "5 min", "1 hr", "1 hr 5 min". */
    static String length(long minutes) {
        long h = minutes / HOUR;
        long m = minutes % HOUR;
        if (h == 0) return m + " min";
        return h + " hr" + (m == 0 ? "" : " " + m + " min");
    }

    /** "7:00 PM", or "19:00" when the phone is set to 24-hour time ({@code h24}). */
    static String clock(long at, boolean h24) {
        return format(h24 ? "HH:mm" : "h:mm a", at);
    }

    /** "7:00 PM", or "Fri 7:00 PM" on another day than {@code now}. */
    static String clockFrom(long now, long at, boolean h24) {
        return (daysBetween(now, at) == 0 ? "" : format("EEE ", at)) + clock(at, h24);
    }

    /** "Starts in 30 min", "Starting now", "Started at 7:00 PM"; all-day: "Tomorrow". */
    static String starts(long now, long begins, boolean allDay, boolean h24) {
        long days = daysBetween(now, begins);
        if (allDay) return days <= 0 ? "Today" : days == 1 ? "Tomorrow" : "In " + days + " days";
        long minutes = (begins - ringsAt(now, 0)) / MINUTE_MS;
        if (minutes < 0) return "Started at " + clock(begins, h24);
        if (minutes == 0) return "Starting now";
        if (minutes < 24 * HOUR) return "Starts in " + length(minutes);
        return days == 1 ? "Starts tomorrow" : "Starts in " + days + " days";
    }

    /** Under the choices: how far it can go, or why it can't ring again. */
    static String limit(long now, long until, boolean allDay, boolean h24) {
        int max = maxMinutes(now, until);
        if (max == 0) return allDay ? "The day is over, so it can’t ring again" : "It’s time now, so it can’t ring again";
        if (max == MAX_MINUTES) return "Up to 24 hours";
        return allDay ? "Until the end of the day" : "Up to " + clockFrom(now, until, h24) + ", when it starts";
    }

    private static String format(String pattern, long at) {
        return new SimpleDateFormat(pattern, Locale.ENGLISH).format(new Date(at));
    }

    private static long daysBetween(long from, long to) {
        // Rounded: a day is 23 or 25 hours when the clocks change.
        return Math.round((midnight(to) - midnight(from)) / (24.0 * HOUR * MINUTE_MS));
    }

    private static long midnight(long at) {
        Calendar c = Calendar.getInstance();
        c.setTimeInMillis(at);
        c.set(Calendar.HOUR_OF_DAY, 0);
        c.set(Calendar.MINUTE, 0);
        c.set(Calendar.SECOND, 0);
        c.set(Calendar.MILLISECOND, 0);
        return c.getTimeInMillis();
    }
}
