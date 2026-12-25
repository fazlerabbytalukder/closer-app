package app.closer.moments;

import android.content.Context;
import android.content.SharedPreferences;

import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

import java.util.ArrayList;
import java.util.Collections;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Set;

/**
 * The pop-ups to come, kept on the phone so they open with the app closed,
 * after a restart and with no internet. One is "due" from its moment until a
 * button on it is tapped ("answered"), for up to {@link #KEEP_MS}.
 */
final class MomentStore {
    /** A phone that was off or put down still shows it this long after. */
    static final long KEEP_MS = 12 * 60 * 60_000L;

    /**
     * An event only heard of after it began opens its pop-up when it's this
     * fresh (the phone was offline); older ones are history (just signed in).
     */
    static final long HEARD_LATE_MS = 30 * 60_000L;

    /** Put away without an answer: back after this... */
    static final long AGAIN_SOON_MS = 5 * 60_000L;
    static final int AGAIN_SOON_TIMES = 3;

    /** ...then this often. */
    static final long AGAIN_LATER_MS = 30 * 60_000L;

    static final class Moment {
        final JSONObject json;

        Moment(JSONObject json) {
            this.json = json;
        }

        String key() {
            return json.optString("key");
        }

        long at() {
            return json.optLong("at");
        }

        String text(String name) {
            return json.optString(name);
        }
    }

    private final SharedPreferences prefs;

    MomentStore(Context context) {
        prefs = context.getSharedPreferences("closer_moments", Context.MODE_PRIVATE);
    }

    private List<Moment> all() {
        List<Moment> out = new ArrayList<>();
        try {
            JSONArray list = new JSONArray(prefs.getString("moments", "[]"));
            for (int i = 0; i < list.length(); i++) out.add(new Moment(list.getJSONObject(i)));
        } catch (JSONException e) {
            // Unreadable: the app sets them again when it next runs.
        }
        Collections.sort(out, (a, b) -> Long.compare(a.at(), b.at()));
        return out;
    }

    private Set<String> answered() {
        return new HashSet<>(prefs.getStringSet("answered", Collections.emptySet()));
    }

    /** key → {"n": times shown, "at": when to show it again}. */
    private JSONObject shown() {
        try {
            return new JSONObject(prefs.getString("shown", "{}"));
        } catch (JSONException e) {
            return new JSONObject();
        }
    }

    /** Replaces the list with the app's latest. */
    void set(List<Moment> next, long now) {
        // Remembered by age, not by being in the list: it's empty for a beat
        // while the app starts, and what's waiting mustn't be lost to that.
        Set<String> known = recent(prefs.getStringSet("known", Collections.emptySet()), now);
        Set<String> answered = recent(answered(), now);
        JSONObject shown = shown();
        for (String key : keys(shown)) {
            if (isOld(key, now)) shown.remove(key);
        }
        JSONArray list = new JSONArray();
        for (Moment m : next) {
            list.put(m.json);
            if (known.add(m.key()) && now - m.at() > HEARD_LATE_MS) answered.add(m.key());
        }
        prefs.edit()
                .putString("moments", list.toString())
                .putStringSet("known", known)
                .putStringSet("answered", answered)
                .putString("shown", shown.toString())
                .commit();
    }

    /** Keys end in "@" and their moment (event_popups.dart). */
    private static boolean isOld(String key, long now) {
        try {
            return now - Long.parseLong(key.substring(key.lastIndexOf('@') + 1)) > KEEP_MS;
        } catch (NumberFormatException e) {
            return true;
        }
    }

    private static Set<String> recent(Set<String> keys, long now) {
        Set<String> out = new HashSet<>();
        for (String key : keys) {
            if (!isOld(key, now)) out.add(key);
        }
        return out;
    }

    private static List<String> keys(JSONObject o) {
        List<String> out = new ArrayList<>();
        for (Iterator<String> it = o.keys(); it.hasNext(); ) out.add(it.next());
        return out;
    }

    /** Begun and not answered yet, oldest first. */
    List<Moment> due(long now) {
        Set<String> answered = answered();
        List<Moment> out = new ArrayList<>();
        for (Moment m : all()) {
            if (m.at() <= now && now - m.at() < KEEP_MS && !answered.contains(m.key())) out.add(m);
        }
        return out;
    }

    /** Whether one of {@code due} should open now (not put away a moment ago). */
    boolean shouldShow(List<Moment> due, long now) {
        JSONObject shown = shown();
        for (Moment m : due) {
            JSONObject s = shown.optJSONObject(m.key());
            if (s == null || s.optLong("at") <= now) return true;
        }
        return false;
    }

    /** They opened: come back later unless they're answered first. */
    void markShown(List<Moment> due, long now) {
        JSONObject shown = shown();
        for (Moment m : due) {
            JSONObject old = shown.optJSONObject(m.key());
            int n = (old == null ? 0 : old.optInt("n")) + 1;
            JSONObject s = new JSONObject();
            put(s, "n", n);
            put(s, "at", now + (n <= AGAIN_SOON_TIMES ? AGAIN_SOON_MS : AGAIN_LATER_MS));
            put(shown, m.key(), s);
        }
        prefs.edit().putString("shown", shown.toString()).commit();
    }

    void answer(String key) {
        Set<String> answered = answered();
        answered.add(key);
        prefs.edit().putStringSet("answered", answered).commit();
    }

    /** When to look again: the next moment, or one to bring back. 0 = never. */
    long nextCheck(long now) {
        long next = Long.MAX_VALUE;
        for (Moment m : all()) {
            if (m.at() > now) next = Math.min(next, m.at());
        }
        JSONObject shown = shown();
        for (Moment m : due(now)) {
            JSONObject s = shown.optJSONObject(m.key());
            next = Math.min(next, s == null ? now : Math.max(now, s.optLong("at")));
        }
        return next == Long.MAX_VALUE ? 0 : next;
    }

    private static void put(JSONObject o, String key, Object value) {
        try {
            o.put(key, value);
        } catch (JSONException e) {
            throw new IllegalArgumentException(e);
        }
    }
}
