package app.closer.screenguard;

import android.app.Activity;
import android.content.pm.PackageManager;
import android.hardware.biometrics.BiometricManager;
import android.hardware.biometrics.BiometricPrompt;
import android.hardware.fingerprint.FingerprintManager;
import android.os.Build;
import android.os.CancellationSignal;

import androidx.annotation.NonNull;
import androidx.annotation.Nullable;
import androidx.annotation.RequiresApi;

import java.util.concurrent.atomic.AtomicBoolean;

import io.flutter.plugin.common.BinaryMessenger;
import io.flutter.plugin.common.MethodCall;
import io.flutter.plugin.common.MethodChannel;

/**
 * Method channel "app.closer/app_lock" (lib/core/services/app_lock.dart), for
 * the app and the chat head alike.
 *
 * <ul>
 *   <li>"canUseBiometrics": a fingerprint or face is set up on this phone.</li>
 *   <li>"authenticate" (title, usePin): Android's own fingerprint / face prompt; true
 *       once it's them. "Use PIN", back or too many tries: false.</li>
 *   <li>"hideInRecents": no picture of the app among the recent apps
 *       (Android 13+).</li>
 * </ul>
 *
 * Android's own prompt (9+) rather than the androidx one: that needs the app
 * to run in another kind of activity. Older phones use the PIN.
 */
final class AppLockChannel implements MethodChannel.MethodCallHandler {
    private MethodChannel channel;
    private Activity activity;

    /** The prompt on screen. */
    private CancellationSignal prompt;

    void attach(@NonNull BinaryMessenger messenger) {
        channel = new MethodChannel(messenger, "app.closer/app_lock");
        channel.setMethodCallHandler(this);
    }

    void detach() {
        channel.setMethodCallHandler(null);
        channel = null;
    }

    void setActivity(@Nullable Activity a) {
        if (a == null && prompt != null) prompt.cancel();
        activity = a;
    }

    @Override
    public void onMethodCall(@NonNull MethodCall call, @NonNull MethodChannel.Result result) {
        switch (call.method) {
            case "canUseBiometrics":
                result.success(activity != null && canUseBiometrics(activity));
                break;
            case "authenticate":
                if (activity == null || prompt != null || !canUseBiometrics(activity)) {
                    result.success(false);
                } else {
                    authenticate(activity, String.valueOf((Object) call.argument("title")),
                            String.valueOf((Object) call.argument("usePin")), result);
                }
                break;
            case "hideInRecents":
                if (activity != null && Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
                    activity.setRecentsScreenshotEnabled(!Boolean.TRUE.equals(call.arguments));
                }
                result.success(null);
                break;
            default:
                result.notImplemented();
        }
    }

    @SuppressWarnings("deprecation")
    private static boolean canUseBiometrics(@NonNull Activity a) {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.P) return false;
        try {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
                BiometricManager m = a.getSystemService(BiometricManager.class);
                return m != null && m.canAuthenticate(BiometricManager.Authenticators.BIOMETRIC_WEAK)
                        == BiometricManager.BIOMETRIC_SUCCESS;
            }
            if (Build.VERSION.SDK_INT == Build.VERSION_CODES.Q) {
                BiometricManager m = a.getSystemService(BiometricManager.class);
                return m != null && m.canAuthenticate() == BiometricManager.BIOMETRIC_SUCCESS;
            }
            if (!a.getPackageManager().hasSystemFeature(PackageManager.FEATURE_FINGERPRINT)) return false;
            FingerprintManager f = a.getSystemService(FingerprintManager.class);
            return f != null && f.isHardwareDetected() && f.hasEnrolledFingerprints();
        } catch (SecurityException e) {
            return false;
        }
    }

    @RequiresApi(Build.VERSION_CODES.P)
    private void authenticate(@NonNull Activity a, @NonNull String title, @NonNull String usePin,
                              @NonNull MethodChannel.Result result) {
        AtomicBoolean answered = new AtomicBoolean();
        CancellationSignal signal = new CancellationSignal();
        prompt = signal;
        java.util.function.Consumer<Boolean> answer = ok -> {
            if (!answered.compareAndSet(false, true)) return;
            if (prompt == signal) prompt = null;
            result.success(ok);
        };
        BiometricPrompt.Builder b = new BiometricPrompt.Builder(a)
                .setTitle(title)
                .setNegativeButton(usePin, a.getMainExecutor(), (dialog, which) -> answer.accept(false));
        // A face is enough by itself, without a "Confirm" tap.
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) b.setConfirmationRequired(false);
        try {
            b.build().authenticate(signal, a.getMainExecutor(), new BiometricPrompt.AuthenticationCallback() {
                @Override
                public void onAuthenticationSucceeded(BiometricPrompt.AuthenticationResult r) {
                    answer.accept(true);
                }

                @Override
                public void onAuthenticationError(int code, CharSequence message) {
                    answer.accept(false);
                }
                // onAuthenticationFailed (not recognised): the prompt says so
                // and lets them try again.
            });
        } catch (RuntimeException e) {
            // Some phones throw instead of reporting an error: the PIN it is.
            answer.accept(false);
        }
    }
}
