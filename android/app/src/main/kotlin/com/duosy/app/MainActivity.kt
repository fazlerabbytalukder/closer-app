package com.duosy.app

import android.content.Context
import android.os.Bundle
import android.os.PowerManager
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
        super.onCreate(savedInstanceState)
        // Keep the periodic + midnight widget refresh armed (idempotent, KEEP policy).
        WidgetRefreshWorker.schedule(this)
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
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
