package app.closer.moments;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertFalse;
import static org.junit.Assert.assertNull;
import static org.junit.Assert.assertTrue;

import android.content.SharedPreferences;

import org.json.JSONException;
import org.json.JSONObject;
import org.junit.Test;

import java.lang.reflect.Proxy;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.Map;

public class AlarmStoreTest {
    private static final long MIN = 60_000L;
    private static final long NOW = 1_800_000_000_000L / MIN * MIN;
    private static final long BEGINS = NOW + 60 * MIN;
    private static final String KEY = "e@" + BEGINS;

    private final AlarmStore store = new AlarmStore(prefs());

    /** Rings in 30 minutes, for an event in 60. */
    private static JSONObject json(long at) throws JSONException {
        JSONObject o = new JSONObject();
        o.put("moment", KEY).put("begins", BEGINS).put("until", BEGINS).put("title", "Dinner");
        return at == 0 ? o : o.put("at", at);
    }

    private static AlarmStore.Alarm alarm(long at) throws JSONException {
        return new AlarmStore.Alarm(json(at));
    }

    private void ringAt30() throws JSONException {
        store.set(Collections.singletonList(alarm(NOW + 30 * MIN)), NOW);
        assertTrue(store.fire(NOW + 30 * MIN));
    }

    @Test
    public void ringsOnceThenIsOff() throws JSONException {
        store.set(Collections.singletonList(alarm(NOW + 30 * MIN)), NOW);
        assertEquals(NOW + 30 * MIN, store.next());
        assertFalse(store.fire(NOW + 29 * MIN));
        assertTrue(store.fire(NOW + 30 * MIN));
        assertEquals(1, store.ringing(NOW + 31 * MIN).size());
        assertFalse(store.fire(NOW + 31 * MIN));
        store.stop(KEY);
        assertTrue(store.onScreen(NOW + 31 * MIN).isEmpty());
        // The app sending the same list again doesn't bring it back.
        store.set(Collections.singletonList(alarm(NOW + 30 * MIN)), NOW + 31 * MIN);
        assertFalse(store.fire(NOW + 31 * MIN));
        assertEquals(0, store.next());
    }

    @Test
    public void putOffRingsAgainButNeverPastTheEvent() throws JSONException {
        ringAt30();
        long now = NOW + 30 * MIN;
        AlarmStore.Alarm a = store.ringing(now).get(0);
        assertFalse(store.putOff(a, 31, now));
        assertEquals("still ringing", 1, store.ringing(now).size());
        assertTrue(store.putOff(a, 10, now));
        assertTrue(store.onScreen(now).isEmpty());
        assertEquals(NOW + 40 * MIN, store.next());
        assertTrue(store.fire(NOW + 40 * MIN));
        // And again, up to the event itself.
        assertTrue(store.putOff(store.ringing(NOW + 40 * MIN).get(0), 20, NOW + 40 * MIN));
        assertEquals(BEGINS, store.next());
        assertTrue(store.fire(BEGINS));
        assertFalse(store.putOff(store.ringing(BEGINS).get(0), 1, BEGINS));
    }

    @Test
    public void turnedOffItCanStillBeSetAgain() throws JSONException {
        ringAt30();
        long now = NOW + 30 * MIN;
        AlarmStore.Alarm a = store.ringing(now).get(0);
        store.stop(KEY);
        assertNull(store.active(KEY));
        assertTrue(store.putOff(a, 5, now));
        assertEquals(NOW + 35 * MIN, store.next());
    }

    @Test
    public void putOffSurvivesTheAppsNextListUnlessTheEventIsGone() throws JSONException {
        ringAt30();
        long now = NOW + 30 * MIN;
        assertTrue(store.putOff(store.ringing(now).get(0), 10, now));
        // The app's list now has the event with its backup at the beginning.
        AlarmStore.Alarm backup = new AlarmStore.Alarm(json(BEGINS).put("backup", true).put("title", "Lunch"));
        store.set(Collections.singletonList(backup), now + MIN);
        assertEquals(NOW + 40 * MIN, store.next());
        assertEquals("Lunch", store.putOff().get(0).text("title"));
        // Moved, deleted, or its alarm turned off.
        AlarmStore.Alarm old = store.putOff().get(0);
        store.set(Collections.emptyList(), now + 2 * MIN);
        assertEquals(0, store.next());
        assertFalse(store.putOff(old, 5, now + 2 * MIN));
    }

    @Test
    public void backupOnlyWhenTheReminderDidNotRing() throws JSONException {
        AlarmStore.Alarm backup = new AlarmStore.Alarm(json(BEGINS).put("backup", true));
        store.set(Collections.singletonList(backup), NOW);
        assertEquals(BEGINS, store.next());
        assertTrue(store.fire(BEGINS));

        AlarmStore other = new AlarmStore(prefs());
        other.set(Collections.singletonList(alarm(NOW + 30 * MIN)), NOW);
        other.fire(NOW + 30 * MIN);
        other.stop(KEY);
        other.set(Collections.singletonList(backup), NOW + 31 * MIN);
        assertEquals(0, other.next());
        assertFalse(other.fire(BEGINS));
    }

    @Test
    public void missedStaysUntilTheEventBegins() throws JSONException {
        ringAt30();
        long later = NOW + 45 * MIN;
        assertTrue(store.ringing(later).isEmpty());
        assertEquals(1, store.onScreen(later).size());
        assertTrue(store.putOff(store.onScreen(later).get(0), 5, later));
        assertTrue(store.fire(NOW + 50 * MIN));
        assertTrue(store.onScreen(BEGINS + MIN).isEmpty());
    }

    @Test
    public void aRingingOneComesBeforeAMissedOne() throws JSONException {
        long begins = NOW + 90 * MIN;
        JSONObject second = new JSONObject().put("moment", "f@" + begins)
                .put("begins", begins).put("until", begins).put("at", NOW + 50 * MIN);
        store.set(Arrays.asList(alarm(NOW + 30 * MIN), new AlarmStore.Alarm(second)), NOW);
        assertTrue(store.fire(NOW + 30 * MIN));
        assertTrue(store.fire(NOW + 50 * MIN));
        assertEquals("f@" + begins, store.onScreen(NOW + 50 * MIN).get(0).moment());
        assertEquals(2, store.onScreen(NOW + 50 * MIN).size());
    }

    @Test
    public void aPhoneThatWasOffRingsItLateButNotHoursLate() throws JSONException {
        store.set(Collections.singletonList(alarm(NOW + 30 * MIN)), NOW);
        assertTrue(store.fire(NOW + 55 * MIN));

        AlarmStore other = new AlarmStore(prefs());
        other.set(Collections.singletonList(alarm(NOW + 30 * MIN)), NOW);
        assertFalse(other.fire(BEGINS + MIN));
        assertEquals(0, other.next());
    }

    /** Just enough of SharedPreferences, in memory. */
    private static SharedPreferences prefs() {
        Map<String, Object> values = new HashMap<>();
        ClassLoader loader = AlarmStoreTest.class.getClassLoader();
        Object editor = Proxy.newProxyInstance(loader, new Class<?>[] {SharedPreferences.Editor.class}, (self, m, args) -> {
            if (m.getName().equals("commit")) return true;
            values.put((String) args[0], args[1]);
            return self;
        });
        return (SharedPreferences) Proxy.newProxyInstance(loader, new Class<?>[] {SharedPreferences.class},
                (self, m, args) -> m.getName().equals("edit") ? editor : values.getOrDefault(args[0], args[1]));
    }
}
