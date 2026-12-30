package app.closer.screenguard;

import android.app.Activity;
import android.content.ContentResolver;
import android.database.ContentObserver;
import android.net.Uri;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.provider.MediaStore;
import android.view.WindowManager;

import androidx.annotation.Nullable;

import androidx.annotation.NonNull;
import androidx.lifecycle.DefaultLifecycleObserver;
import androidx.lifecycle.Lifecycle;
import androidx.lifecycle.LifecycleOwner;

import java.util.ArrayList;
import java.util.Collection;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;
import java.util.function.Consumer;

import io.flutter.embedding.engine.plugins.FlutterPlugin;
import io.flutter.embedding.engine.plugins.activity.ActivityAware;
import io.flutter.embedding.engine.plugins.activity.ActivityPluginBinding;
import io.flutter.embedding.engine.plugins.lifecycle.HiddenLifecycleReference;
import io.flutter.plugin.common.MethodCall;
import io.flutter.plugin.common.MethodChannel;

/**
 * Method channel "app.closer/screen_guard" (lib/core/services/screen_guard.dart),
 * for whichever activity runs the engine: the app, or the chat head.
 *
 * <ul>
 *   <li>"screenshot": Android 14+ tells us the user took a screenshot.
 *       Older Android has no such callback, so there a new picture landing
 *       in the phone's gallery while the app is on screen counts as one
 *       (see {@link #onNewMedia}).</li>
 *   <li>"recording" (true/false): Android 15+ tells us a screen recording
 *       started or stopped showing the app. Older Android: a new video
 *       saved while the app is on screen, i.e. a recording just ended.</li>
 *   <li>"ignoreOwnMedia": the app is about to save a photo itself, so the
 *       gallery watch doesn't take it for a screenshot.</li>
 *   <li>"setSecure": blocks screenshots and recording (a snap on screen).</li>
 *   <li>"claimRecordingReport": true once per recording, for the whole app.</li>
 * </ul>
 *
 * The app and an open chat head can both be on screen, each with its own
 * engine and chat. They share this process, so one screenshot or recording
 * is reported to one of them only, not twice.
 */
public class CloserScreenGuardPlugin
        implements FlutterPlugin, ActivityAware, MethodChannel.MethodCallHandler, DefaultLifecycleObserver {
    // --- Shared by every window (main thread only) ------------------------

    /** How long to wait for the other window's call about the same screenshot. */
    private static final long SHOT_GATHER_MS = 300;
    private static final Handler main = new Handler(Looper.getMainLooper());
    private static final List<CloserScreenGuardPlugin> shotWindows = new ArrayList<>();

    /** A chat line was posted for the screen recording now going on. */
    private static boolean recordingClaimed = false;

    /** The app saves a photo of its own until then (elapsed realtime). */
    private static long ownMediaUntil = 0;

    /** Gallery items already reported (one save sends several changes). */
    private static final Set<String> seenMedia = new LinkedHashSet<>();

    /**
     * Older Android: a picture or video was added to the gallery while this
     * window is on screen. Nothing else adds to the gallery while someone is
     * reading the chat, so it's taken for a screenshot / screen recording.
     */
    private void onNewMedia(@Nullable Uri uri, boolean video) {
        if (!started || uri == null || SystemClock.elapsedRealtime() < ownMediaUntil) return;
        // The collection itself changed, not one new item: not a new file.
        if (uri.getLastPathSegment() == null || !uri.getLastPathSegment().matches("\\d+")) return;
        if (!seenMedia.add(uri.toString())) return;
        while (seenMedia.size() > 20) seenMedia.remove(seenMedia.iterator().next());
        if (video) {
            // Only reported once saved, so start and stop at once: one line.
            setRecording(true);
            main.postDelayed(() -> setRecording(false), 1500);
        } else {
            onScreenshot(this);
        }
    }

    /**
     * Every window on screen is told about a screenshot. Gather those calls
     * briefly, then report it once: from the window the user is in.
     */
    private static void onScreenshot(CloserScreenGuardPlugin from) {
        if (!shotWindows.contains(from)) shotWindows.add(from);
        if (shotWindows.size() > 1) return;
        main.postDelayed(() -> {
            // Every window that saw it closed in the meantime.
            if (shotWindows.isEmpty()) return;
            CloserScreenGuardPlugin pick = shotWindows.get(0);
            for (CloserScreenGuardPlugin w : shotWindows) {
                if (w.activity != null && w.activity.hasWindowFocus()) {
                    pick = w;
                    break;
                }
            }
            shotWindows.clear();
            pick.send("screenshot", null);
        }, SHOT_GATHER_MS);
    }

    // --- This window ------------------------------------------------------

    private final AppLockChannel appLock = new AppLockChannel();
    private MethodChannel channel;
    private Activity activity;
    private Lifecycle lifecycle;

    private Object screenCapture;
    private Object screenRecording;

    /**
     * Leaving the app also reports "not visible" while a recording goes on,
     * so that only counts as a stop while the app is in front; coming back
     * re-reads the state in [onStart].
     */
    private boolean recording = false;
    private boolean resumed = false;

    /** On screen (between onStart and onStop). */
    private boolean started = false;

    /** Watches the gallery on Android without the screenshot callbacks. */
    private ContentObserver imageObserver;
    private ContentObserver videoObserver;

    private ContentObserver mediaObserver(boolean video) {
        return new ContentObserver(main) {
            @Override
            public void onChange(boolean selfChange, @Nullable Uri uri) {
                onNewMedia(uri, video);
            }

            @Override
            public void onChange(boolean selfChange, @NonNull Collection<Uri> uris, int flags) {
                // Android 11+ says what happened: only additions count.
                if ((flags & ContentResolver.NOTIFY_INSERT) == 0) return;
                for (Uri u : uris) onNewMedia(u, video);
            }
        };
    }

    private void watchGallery(@NonNull Activity a) {
        ContentResolver r = a.getContentResolver();
        try {
            if (Build.VERSION.SDK_INT < Build.VERSION_CODES.UPSIDE_DOWN_CAKE && imageObserver == null) {
                imageObserver = mediaObserver(false);
                r.registerContentObserver(MediaStore.Images.Media.EXTERNAL_CONTENT_URI, true, imageObserver);
            }
            if (Build.VERSION.SDK_INT < Build.VERSION_CODES.VANILLA_ICE_CREAM && videoObserver == null) {
                videoObserver = mediaObserver(true);
                r.registerContentObserver(MediaStore.Video.Media.EXTERNAL_CONTENT_URI, true, videoObserver);
            }
        } catch (SecurityException e) {
            // Some phones restrict it: no notices there, nothing breaks.
        }
    }

    private void unwatchGallery(@NonNull Activity a) {
        ContentResolver r = a.getContentResolver();
        if (imageObserver != null) r.unregisterContentObserver(imageObserver);
        if (videoObserver != null) r.unregisterContentObserver(videoObserver);
        imageObserver = null;
        videoObserver = null;
    }

    @Override
    public void onAttachedToEngine(@NonNull FlutterPluginBinding binding) {
        channel = new MethodChannel(binding.getBinaryMessenger(), "app.closer/screen_guard");
        channel.setMethodCallHandler(this);
        appLock.attach(binding.getBinaryMessenger());
    }

    @Override
    public void onDetachedFromEngine(@NonNull FlutterPluginBinding binding) {
        channel.setMethodCallHandler(null);
        channel = null;
        appLock.detach();
    }

    // --- Activity ---------------------------------------------------------

    @Override
    public void onAttachedToActivity(@NonNull ActivityPluginBinding binding) {
        activity = binding.getActivity();
        appLock.setActivity(activity);
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.UPSIDE_DOWN_CAKE) {
            screenCapture = (Activity.ScreenCaptureCallback) () -> onScreenshot(this);
        }
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.VANILLA_ICE_CREAM) {
            screenRecording = (Consumer<Integer>) state -> {
                boolean on = state == WindowManager.SCREEN_RECORDING_STATE_VISIBLE;
                if (on || resumed) setRecording(on);
            };
        }
        // Added late, the observer still gets onStart / onResume if the
        // activity is already there.
        lifecycle = ((HiddenLifecycleReference) binding.getLifecycle()).getLifecycle();
        lifecycle.addObserver(this);
    }

    @Override
    public void onDetachedFromActivityForConfigChanges() {
        onDetachedFromActivity();
    }

    @Override
    public void onReattachedToActivityForConfigChanges(@NonNull ActivityPluginBinding binding) {
        onAttachedToActivity(binding);
    }

    @Override
    public void onDetachedFromActivity() {
        if (lifecycle != null) {
            lifecycle.removeObserver(this);
            lifecycle = null;
        }
        if (activity != null) unregister(activity);
        shotWindows.remove(this);
        resumed = false;
        activity = null;
        appLock.setActivity(null);
        screenCapture = null;
        screenRecording = null;
    }

    @Override
    public void onStart(@NonNull LifecycleOwner owner) {
        if (activity == null) return;
        started = true;
        watchGallery(activity);
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.UPSIDE_DOWN_CAKE && screenCapture != null) {
            activity.registerScreenCaptureCallback(activity.getMainExecutor(),
                    (Activity.ScreenCaptureCallback) screenCapture);
        }
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.VANILLA_ICE_CREAM && screenRecording != null) {
            @SuppressWarnings("unchecked")
            int state = activity.getWindowManager().addScreenRecordingCallback(
                    activity.getMainExecutor(), (Consumer<Integer>) screenRecording);
            boolean on = state == WindowManager.SCREEN_RECORDING_STATE_VISIBLE;
            // No recording now, even if this window never saw the last one
            // stop (it ended while the app was away): the next one is new.
            if (!on) recordingClaimed = false;
            setRecording(on);
        }
    }

    @Override
    public void onResume(@NonNull LifecycleOwner owner) {
        resumed = true;
    }

    @Override
    public void onPause(@NonNull LifecycleOwner owner) {
        resumed = false;
    }

    @Override
    public void onStop(@NonNull LifecycleOwner owner) {
        if (activity != null) unregister(activity);
    }

    private void unregister(@NonNull Activity a) {
        started = false;
        unwatchGallery(a);
        try {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.UPSIDE_DOWN_CAKE && screenCapture != null) {
                a.unregisterScreenCaptureCallback((Activity.ScreenCaptureCallback) screenCapture);
            }
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.VANILLA_ICE_CREAM && screenRecording != null) {
                @SuppressWarnings("unchecked")
                Consumer<Integer> cb = (Consumer<Integer>) screenRecording;
                a.getWindowManager().removeScreenRecordingCallback(cb);
            }
        } catch (IllegalArgumentException | IllegalStateException e) {
            // Not registered (stopped before it started): nothing to undo.
        }
    }

    private void setRecording(boolean on) {
        if (on == recording) return;
        recording = on;
        // The recording is over: the next one gets its own chat line.
        if (!on) recordingClaimed = false;
        send("recording", on);
    }

    private void send(String method, Object args) {
        if (channel != null) channel.invokeMethod(method, args);
    }

    // --- Calls from Dart --------------------------------------------------

    @Override
    public void onMethodCall(@NonNull MethodCall call, @NonNull MethodChannel.Result result) {
        switch (call.method) {
            case "setSecure": {
                if (activity == null) {
                    result.success(false);
                    break;
                }
                if (Boolean.TRUE.equals(call.arguments)) {
                    activity.getWindow().addFlags(WindowManager.LayoutParams.FLAG_SECURE);
                } else {
                    activity.getWindow().clearFlags(WindowManager.LayoutParams.FLAG_SECURE);
                }
                result.success(true);
                break;
            }
            case "canDetect":
                // Callbacks on 14+, the gallery watch before that.
                result.success(true);
                break;
            case "ignoreOwnMedia":
                // A save takes a moment; the gallery reports it shortly after.
                ownMediaUntil = SystemClock.elapsedRealtime() + 8000;
                result.success(null);
                break;
            case "isRecording":
                result.success(recording);
                break;
            case "claimRecordingReport":
                if (recordingClaimed) {
                    result.success(false);
                } else {
                    recordingClaimed = true;
                    result.success(true);
                }
                break;
            default:
                result.notImplemented();
        }
    }
}
