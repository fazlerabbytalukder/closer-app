package app.closer.moments;

import static org.junit.Assert.assertArrayEquals;
import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertFalse;
import static org.junit.Assert.assertTrue;

import org.junit.Test;

import java.util.Calendar;

public class AlarmRulesTest {
    private static long at(int day, int hour, int minute, int second) {
        Calendar c = Calendar.getInstance();
        c.clear();
        c.set(2026, Calendar.DECEMBER, day, hour, minute, second);
        return c.getTimeInMillis();
    }

    private final long begins = at(7, 19, 0, 0);

    @Test
    public void neverLaterThanTheEvent() {
        long now = at(7, 18, 30, 0);
        assertEquals(30, AlarmRules.maxMinutes(now, begins));
        assertTrue(AlarmRules.allowed(now, 30, begins));
        assertEquals(begins, AlarmRules.ringsAt(now, 30));
        assertFalse(AlarmRules.allowed(now, 31, begins));
        assertFalse(AlarmRules.allowed(now, 0, begins));
        assertFalse(AlarmRules.allowed(now, -5, begins));
    }

    @Test
    public void whateverTheSecondItNeverPassesTheEvent() {
        for (long now = at(7, 18, 50, 0); now < at(7, 19, 5, 0); now += 1000) {
            int max = AlarmRules.maxMinutes(now, begins);
            if (max == 0) continue;
            long rings = AlarmRules.ringsAt(now, max);
            assertTrue(rings <= begins);
            assertTrue(rings > now);
        }
        assertEquals(0, AlarmRules.maxMinutes(at(7, 18, 59, 40), begins));
        assertEquals(0, AlarmRules.maxMinutes(begins, begins));
        assertEquals(0, AlarmRules.maxMinutes(at(7, 20, 0, 0), begins));
    }

    @Test
    public void ringsOnTheMinuteItSays() {
        assertEquals(at(7, 18, 40, 0), AlarmRules.ringsAt(at(7, 18, 30, 20), 10));
        assertEquals(at(7, 18, 41, 0), AlarmRules.ringsAt(at(7, 18, 30, 45), 10));
    }

    @Test
    public void atMostADayInOneGo() {
        assertEquals(24 * 60, AlarmRules.maxMinutes(at(7, 19, 0, 0), at(12, 19, 0, 0)));
    }

    @Test
    public void quickPicksFit() {
        assertArrayEquals(new int[] {}, AlarmRules.picks(4));
        assertArrayEquals(new int[] {5, 10}, AlarmRules.picks(14));
        assertArrayEquals(new int[] {5, 10, 15, 30}, AlarmRules.picks(30));
        assertArrayEquals(new int[] {5, 10, 30, 60}, AlarmRules.picks(60));
        assertArrayEquals(new int[] {10, 30, 60, 180}, AlarmRules.picks(1440));
        assertEquals(10, AlarmRules.usual(30));
        assertEquals(5, AlarmRules.usual(9));
        assertEquals(3, AlarmRules.usual(3));
        assertEquals(0, AlarmRules.usual(0));
    }

    @Test
    public void plusAndMinus() {
        assertEquals(8, AlarmRules.more(7, 30));
        assertEquals(15, AlarmRules.more(10, 30));
        assertEquals(37, AlarmRules.more(35, 37));
        assertEquals(75, AlarmRules.more(60, 600));
        assertEquals(35, AlarmRules.less(37));
        assertEquals(9, AlarmRules.less(10));
        assertEquals(55, AlarmRules.less(60));
        assertEquals(60, AlarmRules.less(75));
        assertEquals(1, AlarmRules.less(1));
    }

    @Test
    public void words() {
        assertEquals("30 min", AlarmRules.length(30));
        assertEquals("1 hr", AlarmRules.length(60));
        assertEquals("1 hr 5 min", AlarmRules.length(65));
        assertEquals("Starts in 30 min", AlarmRules.starts(at(7, 18, 30, 0), begins, false, false));
        assertEquals("Starting now", AlarmRules.starts(at(7, 19, 0, 5), begins, false, false));
        assertEquals("Started at 7:00 PM", AlarmRules.starts(at(7, 19, 5, 0), begins, false, false));
        assertEquals("Starts tomorrow", AlarmRules.starts(at(6, 18, 0, 0), begins, false, false));
        assertEquals("Starts in 3 days", AlarmRules.starts(at(4, 9, 0, 0), begins, false, false));
        assertEquals("Today", AlarmRules.starts(at(7, 9, 0, 0), at(7, 9, 0, 0), true, false));
        assertEquals("Tomorrow", AlarmRules.starts(at(6, 20, 0, 0), at(7, 9, 0, 0), true, false));
        assertEquals("Up to 7:00 PM, when it starts", AlarmRules.limit(at(7, 18, 30, 0), begins, false, false));
        assertEquals("Up to Mon 7:00 PM, when it starts", AlarmRules.limit(at(6, 20, 0, 0), begins, false, false));
        assertEquals("Up to 24 hours", AlarmRules.limit(at(4, 9, 0, 0), begins, false, false));
        assertEquals("Until the end of the day", AlarmRules.limit(at(7, 9, 0, 0), at(7, 23, 59, 0), true, false));
        assertEquals("It’s time now, so it can’t ring again", AlarmRules.limit(begins, begins, false, false));
    }

    @Test
    public void timesFollowThePhonesClock() {
        long begins = at(7, 19, 0, 0);
        assertEquals("7:00 PM", AlarmRules.clock(begins, false));
        assertEquals("19:00", AlarmRules.clock(begins, true));
        assertEquals("08:05", AlarmRules.clock(at(7, 8, 5, 0), true));
        assertEquals("Mon 19:00", AlarmRules.clockFrom(at(6, 20, 0, 0), begins, true));
        assertEquals("Mon 7:00 PM", AlarmRules.clockFrom(at(6, 20, 0, 0), begins, false));
        assertEquals("Started at 19:00", AlarmRules.starts(at(7, 19, 5, 0), begins, false, true));
        assertEquals("Up to 19:00, when it starts", AlarmRules.limit(at(7, 18, 30, 0), begins, false, true));
    }
}
