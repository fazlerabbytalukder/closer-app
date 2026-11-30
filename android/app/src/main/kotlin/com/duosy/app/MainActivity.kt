package com.duosy.app

import android.os.Bundle
import com.duosy.app.work.WidgetRefreshWorker
import io.flutter.embedding.android.FlutterActivity

// Chat privacy (screenshots, screen recording, blocking them on a snap) lives
// in packages/closer_screen_guard, so the chat head gets it too.
class MainActivity : FlutterActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        // Keep the periodic + midnight widget refresh armed (idempotent, KEEP policy).
        WidgetRefreshWorker.schedule(this)
    }
}
