package app.closer.moments;

import android.content.Context;
import android.content.SharedPreferences;

import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * The alarms to come and the ones that rang, kept on the phone so they ring,
 * stop and ring again with the app closed. An alarm that rang stays "active"
 * (ringing, missed or put off) until it's turned off or its event begins.
 * Guarded by Moments.class, like {@link MomentStore}.
 */
final class AlarmStore {
    /** Rings this long, then goes quiet if nobody's there. */
    static final long RING_MS = 10 * 60_000L;

    /** A phone that was off still rings it this late (not hours later, at night). */
    static final long LATE_MS = 60 * 60_000L;

    private static final long DAY_MS = 24 * 60 * 60_000L;

    static final class Alarm {
        final JSONObject json;

        Alarm(JSONObject json) {
            this.json = json;
        }

        /** The event and its beginning ("id@ms"): the key of its pop-up too. */
        String moment() {
            return json.optString("moment");
        }

        /** When it rings. 0: not again (it did, or the event has begun). */
        long at() {
            return json.optLong("at");
        }

        long begins() {
            return json.optLong("begins");
        }

        /** The last moment it may be put off to. */
        long until() {
            return json.optLong("until");
        }

        boolean allDay() {
            return json.optBoolean("allDay");
        }

        /**
         * Rings when the event begins because its reminder was already past
         * when it was planned: not if the reminder did ring.
         */
        boolean backup() {
            return json.optBoolean("backup");
        }

        /** Since when it rings; 0 while it's put off. */
        long since() {
            return json.optLong("since");
        }

        String text(String name) {
            return json.optString(name);
        }

        /** Either side: the clock may be moved while it rings. */
        boolean isRinging(long now) {
            return since() > 0 && Math.abs(now - since()) < RING_MS;
        }

        private String key() {
            return moment() + "|" + at();
        }

        private Alarm with(long at, long since) {
            try {
                return new Alarm(new JSONObject(json.toString()).put("at", at).put("since", since));
            } catch (JSONException e) {
                throw new IllegalStateException(e);
            }
        }
    }

    private final SharedPreferences prefs;

    AlarmStore(Context context) {
        this(context.getSharedPreferences("closer_alarms", Context.MODE_PRIVATE));
    }

    AlarmStore(SharedPreferences prefs) {
        this.prefs = prefs;
    }

    private List<Alarm> read(String name) {
        List<Alarm> out = new ArrayList<>();
        try {
            JSONArray list = new JSONArray(prefs.getString(name, "[]"));
            for (int i = 0; i < list.length(); i++) out.add(new Alarm(list.getJSONObject(i)));
        } catch (JSONException e) {
            // Unreadable: the app sets them again when it next runs.
        }
        Collections.sort(out, (a, b) -> Long.compare(a.at(), b.at()));
        return out;
    }

    private static String write(List<Alarm> alarms) {
        JSONArray list = new JSONArray();
        for (Alarm a : alarms) list.put(a.json);
        return list.toString();
    }

    private Set<String> strings(String name) {
        return new HashSet<>(prefs.getStringSet(name, Collections.emptySet()));
    }

    /**
     * Replaces the list with the app's latest: every event still on with an
     * alarm. One that rang or was put off goes when its event isn't there any
     * more (moved, deleted, or its alarm turned off).
     */
    void set(List<Alarm> events, long now) {
        Map<String, Alarm> live = new HashMap<>();
        List<Alarm> alarms = new ArrayList<>();
        for (Alarm e : events) {
            live.put(e.moment(), e);
            if (e.at() > 0) alarms.add(e);
        }
        List<Alarm> active = new ArrayList<>();
        for (Alarm a : read("active")) {
            Alarm latest = live.get(a.moment());
            if (latest != null) active.add(latest.with(a.at(), a.since()));
        }
        Set<String> rang = new HashSet<>();
        for (String key : strings("rang")) {
            if (now - beginsOf(key) < DAY_MS) rang.add(key);
        }
        prefs.edit()
                .putString("alarms", write(alarms))
                .putString("active", write(active))
                .putStringSet("live", new HashSet<>(live.keySet()))
                .putStringSet("rang", rang)
                .commit();
    }

    /** From "id@begins|at". */
    private static long beginsOf(String key) {
        try {
            return Long.parseLong(key.substring(key.lastIndexOf('@') + 1, key.lastIndexOf('|')));
        } catch (RuntimeException e) {
            return 0;
        }
    }

    private static boolean isOff(Set<String> rang, Alarm a) {
        if (rang.contains(a.key())) return true;
        if (!a.backup()) return false;
        for (String key : rang) {
            if (key.startsWith(a.moment() + "|")) return true;
        }
        return false;
    }

    /** Starts the ones whose time has come. Whether there were any. */
    boolean fire(long now) {
        boolean began = false;
        List<Alarm> active = new ArrayList<>();
        for (Alarm a : read("active")) {
            if (a.since() == 0) {
                if (a.at() > now) {
                    active.add(a);
                } else if (!tooLate(a, now)) {
                    active.add(a.with(a.at(), now));
                    began = true;
                }
            } else if (isOnScreen(a, now)) {
                active.add(a);
            }
        }
        List<Alarm> later = new ArrayList<>();
        Set<String> rang = strings("rang");
        for (Alarm a : read("alarms")) {
            if (a.at() > now) {
                later.add(a);
            } else if (!isOff(rang, a) && !tooLate(a, now)) {
                rang.add(a.key());
                active.removeIf(b -> b.moment().equals(a.moment()));
                active.add(a.with(a.at(), now));
                began = true;
            }
        }
        prefs.edit()
                .putString("alarms", write(later))
                .putString("active", write(active))
                .putStringSet("rang", rang)
                .commit();
        return began;
    }

    private static boolean tooLate(Alarm a, long now) {
        long late = now - a.at();
        return late > LATE_MS || (late > RING_MS && now >= a.begins());
    }

    /** Ringing, or missed with its event still to come. */
    private static boolean isOnScreen(Alarm a, long now) {
        return a.since() > 0 && (a.isRinging(now) || now < a.begins());
    }

    /** Ringing ones first, then the missed. */
    List<Alarm> onScreen(long now) {
        List<Alarm> out = ringing(now);
        for (Alarm a : read("active")) {
            if (isOnScreen(a, now) && !a.isRinging(now)) out.add(a);
        }
        return out;
    }

    List<Alarm> ringing(long now) {
        List<Alarm> out = new ArrayList<>();
        for (Alarm a : read("active")) {
            if (a.isRinging(now)) out.add(a);
        }
        return out;
    }

    /** Put off, soonest first. */
    List<Alarm> putOff() {
        List<Alarm> out = new ArrayList<>();
        for (Alarm a : read("active")) {
            if (a.since() == 0) out.add(a);
        }
        return out;
    }

    /** Null when it isn't active (any more). */
    Alarm active(String moment) {
        for (Alarm a : read("active")) {
            if (a.moment().equals(moment)) return a;
        }
        return null;
    }

    void stop(String moment) {
        List<Alarm> active = read("active");
        active.removeIf(a -> a.moment().equals(moment));
        prefs.edit().putString("active", write(active)).commit();
    }

    /**
     * Rings it again in {@code minutes}, whether it's ringing or was just
     * turned off. False when that's past the event's own time, or the event
     * was moved or deleted meanwhile.
     */
    boolean putOff(Alarm alarm, int minutes, long now) {
        if (!AlarmRules.allowed(now, minutes, alarm.until())) return false;
        if (!strings("live").contains(alarm.moment())) return false;
        List<Alarm> active = read("active");
        active.removeIf(a -> a.moment().equals(alarm.moment()));
        active.add(alarm.with(AlarmRules.ringsAt(now, minutes), 0));
        prefs.edit().putString("active", write(active)).commit();
        return true;
    }

    /** When the next one rings. 0 = never. */
    long next() {
        long next = Long.MAX_VALUE;
        Set<String> rang = strings("rang");
        for (Alarm a : read("alarms")) {
            if (!isOff(rang, a)) next = Math.min(next, a.at());
        }
        for (Alarm a : putOff()) next = Math.min(next, a.at());
        return next == Long.MAX_VALUE ? 0 : next;
    }
}
