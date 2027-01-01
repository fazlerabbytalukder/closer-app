package app.closer.moments;

import android.content.Context;

import java.util.Collections;
import java.util.HashMap;
import java.util.Locale;
import java.util.Map;

import org.json.JSONException;
import org.json.JSONObject;

/**
 * What these screens say themselves, in the app's language: the app hands the
 * words over (MomentPopups.setWords) and they're kept for when it's closed.
 * English without them.
 */
final class Words {
    private static final String PREFS = "closer_moments_words";
    private static volatile Map<String, String> words = Collections.emptyMap();
    private static volatile Locale locale = Locale.ENGLISH;

    private Words() {}

    static void save(Context context, String language, Map<String, String> words) {
        context.getSharedPreferences(PREFS, Context.MODE_PRIVATE).edit()
                .putString("language", language)
                .putString("words", new JSONObject(words).toString())
                .apply();
        load(context);
    }

    /** Before anything is said: every way into the plugin calls it. */
    static void load(Context context) {
        android.content.SharedPreferences prefs = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
        Map<String, String> read = new HashMap<>();
        try {
            JSONObject o = new JSONObject(prefs.getString("words", "{}"));
            for (java.util.Iterator<String> i = o.keys(); i.hasNext(); ) {
                String english = i.next();
                read.put(english, o.getString(english));
            }
        } catch (JSONException e) {
            read.clear();
        }
        words = read;
        locale = read.isEmpty() ? Locale.ENGLISH : Locale.forLanguageTag(prefs.getString("language", "en"));
    }

    /** {@code english} in the app's language, its {@code %s} filled in. */
    static String of(String english, Object... args) {
        String said = words.getOrDefault(english, english);
        return args.length == 0 ? said : String.format(locale, said, args);
    }

    /** In the language's own digits. */
    static String number(long n) {
        return String.format(locale, "%d", n);
    }

    static Locale locale() {
        return locale;
    }
}
