package com.duosy.app

import android.app.Activity
import android.os.Build
import android.os.Bundle
import android.view.WindowManager
import com.duosy.app.work.WidgetRefreshWorker
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.util.function.Consumer

class MainActivity : FlutterActivity() {
    private var guard: MethodChannel? = null

    /** Android 14+: told when the user takes a screenshot of the app. */
    private val screenCapture: Any? =
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.UPSIDE_DOWN_CAKE) {
            Activity.ScreenCaptureCallback { guard?.invokeMethod("screenshot", null) }
        } else {
            null
        }

    /**
     * Android 15+: told when a screen recording starts or stops showing the app.
     * Leaving the app also reports "not visible" while the recording goes on, so
     * that only counts as a stop while the app is in front; coming back re-reads
     * the state in [onStart].
     */
    private var recording = false
    private var resumed = false
    private val screenRecording: Any? =
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.VANILLA_ICE_CREAM) {
            Consumer<Int> { state ->
                val on = state == WindowManager.SCREEN_RECORDING_STATE_VISIBLE
                if (on || resumed) setRecording(on)
            }
        } else {
            null
        }

    private fun setRecording(on: Boolean) {
        if (on == recording) return
        recording = on
        guard?.invokeMethod("recording", on)
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        // Keep the periodic + midnight widget refresh armed (idempotent, KEEP policy).
        WidgetRefreshWorker.schedule(this)
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        // Chat privacy: block screenshots on a snap, report screenshots in chat.
        guard = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "app.closer/screen_guard").apply {
            setMethodCallHandler { call, result ->
                when (call.method) {
                    "setSecure" -> {
                        if (call.arguments == true) {
                            window.addFlags(WindowManager.LayoutParams.FLAG_SECURE)
                        } else {
                            window.clearFlags(WindowManager.LayoutParams.FLAG_SECURE)
                        }
                        result.success(true)
                    }
                    "canDetect" -> result.success(screenCapture != null)
                    "isRecording" -> result.success(recording)
                    else -> result.notImplemented()
                }
            }
        }
    }

    override fun onStart() {
        super.onStart()
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.UPSIDE_DOWN_CAKE) {
            registerScreenCaptureCallback(mainExecutor, screenCapture as Activity.ScreenCaptureCallback)
        }
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.VANILLA_ICE_CREAM) {
            @Suppress("UNCHECKED_CAST")
            val state = windowManager.addScreenRecordingCallback(mainExecutor, screenRecording as Consumer<Int>)
            setRecording(state == WindowManager.SCREEN_RECORDING_STATE_VISIBLE)
        }
    }

    override fun onResume() {
        super.onResume()
        resumed = true
    }

    override fun onPause() {
        resumed = false
        super.onPause()
    }

    override fun onStop() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.UPSIDE_DOWN_CAKE) {
            unregisterScreenCaptureCallback(screenCapture as Activity.ScreenCaptureCallback)
        }
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.VANILLA_ICE_CREAM) {
            @Suppress("UNCHECKED_CAST")
            windowManager.removeScreenRecordingCallback(screenRecording as Consumer<Int>)
        }
        super.onStop()
    }
}
