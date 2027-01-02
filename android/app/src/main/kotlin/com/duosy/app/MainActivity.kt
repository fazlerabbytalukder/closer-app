package com.duosy.app

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.content.ActivityNotFoundException
import android.content.Context
import android.content.Intent
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.os.PowerManager
import android.provider.Settings
import android.view.View
import android.view.WindowInsets
import android.view.WindowInsetsAnimation
import com.duosy.app.work.WidgetRefreshWorker
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

// Chat privacy (screenshots, screen recording, blocking them on a snap) lives
// in packages/closer_screen_guard, so the chat head gets it too.
class MainActivity : FlutterActivity() {
    /** Audio calls: screen off while the phone is held to the ear. */
    private var proximityLock: PowerManager.WakeLock? = null

    override fun onCreate(savedInstanceState: Bundle?) {
        // Android closed the app in the background and is bringing it back:
        // the intent is the one it was first opened with. An old widget or
        // notification tap would open its page again, so forget it.
        if (savedInstanceState != null) {
            intent = Intent(Intent.ACTION_MAIN).addCategory(Intent.CATEGORY_LAUNCHER).setClass(this, javaClass)
        }
        super.onCreate(savedInstanceState)
        // Keep the periodic + midnight widget refresh armed (idempotent, KEEP policy).
        WidgetRefreshWorker.schedule(this)
        ensureCallChannel()
        refreshInsetsAfterKeyboard()
    }

    /** A tap that comes before the app is up is read from the intent. */
    override fun onNewIntent(intent: Intent) {
        setIntent(intent)
        super.onNewIntent(intent)
    }

    /**
     * When a keyboard animation ends, Flutter puts back the insets it saved
     * for it. Coming back from Home with the keyboard up, those are old ones,
     * with the keyboard still in them, so its space stayed empty on every
     * screen. Asking for the real ones once more puts that right.
     */
    private fun refreshInsetsAfterKeyboard() {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.R) return
        val content = findViewById<View>(android.R.id.content) ?: return
        content.setWindowInsetsAnimationCallback(
            object : WindowInsetsAnimation.Callback(DISPATCH_MODE_CONTINUE_ON_SUBTREE) {
                override fun onProgress(insets: WindowInsets, running: MutableList<WindowInsetsAnimation>) = insets

                override fun onEnd(animation: WindowInsetsAnimation) {
                    if (animation.typeMask and WindowInsets.Type.ime() == 0) return
                    // Posted: this is told before Flutter's own view is.
                    content.post { content.requestApplyInsets() }
                }
            },
        )
    }

    /**
     * Makes the "Incoming calls" channel before the first call rings (the
     * call plugin would make it then, with the same settings), so phones
     * that keep pop-ups off for new apps (Realme, Oppo, Xiaomi...) list it
     * in settings and it can be switched on in advance.
     */
    private fun ensureCallChannel() {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return
        val nm = getSystemService(NotificationManager::class.java)
        if (nm.getNotificationChannel(CALL_CHANNEL) != null) return
        nm.createNotificationChannel(
            NotificationChannel(CALL_CHANNEL, getString(R.string.incoming_calls_channel), NotificationManager.IMPORTANCE_HIGH).apply {
                description = ""
                vibrationPattern = longArrayOf(0, 1000, 500, 1000, 500)
                enableVibration(true)
                setSound(null, null)
                lockscreenVisibility = Notification.VISIBILITY_PUBLIC
            },
        )
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        WidgetDiagnosticsChannel.register(this, flutterEngine.dartExecutor.binaryMessenger)
        NotificationPreviewChannel.register(this, flutterEngine.dartExecutor.binaryMessenger)
        // Which of the given emoji the system font can't draw (an empty box).
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "app.closer/emoji")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "missing" -> {
                        val paint = android.graphics.Paint()
                        val all = (call.arguments as? List<*>).orEmpty().filterIsInstance<String>()
                        result.success(all.filter { !paint.hasGlyph(it) })
                    }
                    else -> result.notImplemented()
                }
            }
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "app.closer/proximity")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "set" -> {
                        setProximity(call.arguments == true)
                        result.success(null)
                    }
                    else -> result.notImplemented()
                }
            }
        // Google sign-in with no Google account on the phone: open Android's
        // "add a Google account" screen.
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "app.closer/accounts")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "addGoogleAccount" -> result.success(openAddGoogleAccount())
                    else -> result.notImplemented()
                }
            }
        // Incoming calls that don't pop up: what's blocking it, and the
        // settings screens that fix it.
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "app.closer/call_alerts")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "status" -> {
                        ensureCallChannel()
                        result.success(callAlertStatus())
                    }
                    "openFullScreenSettings" -> result.success(openFullScreenSettings())
                    "openCallChannelSettings" -> result.success(openCallChannelSettings())
                    else -> result.notImplemented()
                }
            }
    }

    /**
     * Whether an incoming call can pop up over the screen: the full-screen
     * call permission (Android 14+), notifications on, and the importance of
     * flutter_callkit_incoming's "Incoming calls" channel.
     */
    private fun callAlertStatus(): Map<String, Any?> {
        val nm = getSystemService(NotificationManager::class.java)
        val fullScreen = Build.VERSION.SDK_INT < 34 || nm.canUseFullScreenIntent()
        val importance = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            nm.getNotificationChannel(CALL_CHANNEL)?.importance
        } else {
            null
        }
        return mapOf(
            "fullScreen" to fullScreen,
            "notifications" to nm.areNotificationsEnabled(),
            // null: no call has rung yet, so the channel isn't made.
            "channelImportance" to importance,
            "manufacturer" to Build.MANUFACTURER.lowercase(),
            "sdk" to Build.VERSION.SDK_INT,
        )
    }

    /** Android 14+: the "full-screen notifications" switch for this app. */
    private fun openFullScreenSettings(): Boolean {
        if (Build.VERSION.SDK_INT < 34) return false
        return tryStart(
            Intent(Settings.ACTION_MANAGE_APP_USE_FULL_SCREEN_INTENT, Uri.parse("package:$packageName")),
        )
    }

    /**
     * The "Incoming calls" channel's settings (where phones like Realme and
     * Xiaomi keep the pop-up / floating switch), else the app's notifications.
     */
    private fun openCallChannelSettings(): Boolean {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val nm = getSystemService(NotificationManager::class.java)
            if (nm.getNotificationChannel(CALL_CHANNEL) != null &&
                tryStart(
                    Intent(Settings.ACTION_CHANNEL_NOTIFICATION_SETTINGS)
                        .putExtra(Settings.EXTRA_APP_PACKAGE, packageName)
                        .putExtra(Settings.EXTRA_CHANNEL_ID, CALL_CHANNEL),
                )
            ) {
                return true
            }
            if (tryStart(Intent(Settings.ACTION_APP_NOTIFICATION_SETTINGS).putExtra(Settings.EXTRA_APP_PACKAGE, packageName))) {
                return true
            }
        }
        return tryStart(Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS, Uri.parse("package:$packageName")))
    }

    private fun tryStart(intent: Intent): Boolean = try {
        startActivity(intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK))
        true
    } catch (e: ActivityNotFoundException) {
        false
    }

    private companion object {
        /** flutter_callkit_incoming's incoming call channel. */
        const val CALL_CHANNEL = "callkit_incoming_channel_id_v2"
    }

    private fun openAddGoogleAccount(): Boolean {
        val add = Intent(Settings.ACTION_ADD_ACCOUNT)
            .putExtra(Settings.EXTRA_ACCOUNT_TYPES, arrayOf("com.google"))
        for (intent in listOf(add, Intent(Settings.ACTION_SYNC_SETTINGS))) {
            try {
                startActivity(intent)
                return true
            } catch (e: ActivityNotFoundException) {
                // Some phones lack this screen: try the next one.
            }
        }
        return false
    }

    private fun setProximity(on: Boolean) {
        if (on) {
            if (proximityLock?.isHeld == true) return
            val pm = getSystemService(Context.POWER_SERVICE) as PowerManager
            if (!pm.isWakeLockLevelSupported(PowerManager.PROXIMITY_SCREEN_OFF_WAKE_LOCK)) return
            proximityLock = pm.newWakeLock(PowerManager.PROXIMITY_SCREEN_OFF_WAKE_LOCK, "duosy:call").apply {
                setReferenceCounted(false)
                // A safety net: no call keeps it longer than this.
                acquire(4 * 60 * 60 * 1000L)
            }
        } else {
            proximityLock?.let { if (it.isHeld) it.release(PowerManager.RELEASE_FLAG_WAIT_FOR_NO_PROXIMITY) }
            proximityLock = null
        }
    }

    override fun onDestroy() {
        setProximity(false)
        super.onDestroy()
    }
}
