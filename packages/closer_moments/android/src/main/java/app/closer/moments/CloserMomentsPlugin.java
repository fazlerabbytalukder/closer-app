package app.closer.moments;

import android.app.Activity;
import android.content.Context;
import android.text.format.DateFormat;

import androidx.annotation.NonNull;

import org.json.JSONObject;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

import io.flutter.embedding.engine.plugins.FlutterPlugin;
import io.flutter.embedding.engine.plugins.activity.ActivityAware;
import io.flutter.embedding.engine.plugins.activity.ActivityPluginBinding;
import io.flutter.plugin.common.MethodCall;
import io.flutter.plugin.common.MethodChannel;

/** Method channel "closer_moments" (see lib/closer_moments.dart). */
public class CloserMomentsPlugin implements FlutterPlugin, ActivityAware, MethodChannel.MethodCallHandler {
    private MethodChannel channel;
    private Context context;

    /** The app's screen, while there is one: settings open from it. */
    private Activity activity;

    @Override
    public void onAttachedToEngine(@NonNull FlutterPluginBinding binding) {
        context = binding.getApplicationContext();
        Words.load(context);
        channel = new MethodChannel(binding.getBinaryMessenger(), "closer_moments");
        channel.setMethodCallHandler(this);
    }

    @Override
    public void onDetachedFromEngine(@NonNull FlutterPluginBinding binding) {
        channel.setMethodCallHandler(null);
        channel = null;
        context = null;
    }

    @Override
    public void onAttachedToActivity(@NonNull ActivityPluginBinding binding) {
        activity = binding.getActivity();
    }

    @Override
    public void onReattachedToActivityForConfigChanges(@NonNull ActivityPluginBinding binding) {
        activity = binding.getActivity();
    }

    @Override
    public void onDetachedFromActivityForConfigChanges() {
        activity = null;
    }

    @Override
    public void onDetachedFromActivity() {
        activity = null;
    }

    private Context screen() {
        return activity != null ? activity : context;
    }

    @Override
    public void onMethodCall(@NonNull MethodCall call, @NonNull MethodChannel.Result result) {
        try {
            switch (call.method) {
                case "set": {
                    List<Map<String, Object>> list = call.arguments();
                    List<MomentStore.Moment> moments = new ArrayList<>();
                    if (list != null) {
                        for (Map<String, Object> m : list) moments.add(new MomentStore.Moment(new JSONObject(m)));
                    }
                    Moments.set(context, moments);
                    result.success(null);
                    break;
                }
                case "setAlarms": {
                    List<Map<String, Object>> list = call.arguments();
                    List<AlarmStore.Alarm> events = new ArrayList<>();
                    if (list != null) {
                        for (Map<String, Object> m : list) events.add(new AlarmStore.Alarm(new JSONObject(m)));
                    }
                    Alarms.set(context, events);
                    result.success(null);
                    break;
                }
                case "setWords": {
                    Map<String, String> words = call.argument("words");
                    String language = call.argument("language");
                    if (words != null && language != null) Words.save(context, language, words);
                    result.success(null);
                    break;
                }
                case "canOpenOnTop":
                    result.success(Moments.canOpenOnTop(context));
                    break;
                case "canAskOnTop":
                    result.success(Moments.canAskOnTop(context));
                    break;
                case "uses24Hour":
                    result.success(DateFormat.is24HourFormat(context));
                    break;
                case "canBeExact":
                    result.success(Moments.canBeExact(context));
                    break;
                case "openOnTopSettings":
                    result.success(Moments.openOnTopSettings(screen()));
                    break;
                case "openExactSettings":
                    result.success(Moments.openExactSettings(screen()));
                    break;
                default:
                    result.notImplemented();
            }
        } catch (Exception e) {
            result.error("moments", e.getMessage(), null);
        }
    }
}
