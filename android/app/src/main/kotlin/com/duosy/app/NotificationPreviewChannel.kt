package com.duosy.app

import android.app.Notification
import android.app.NotificationManager
import android.content.Context
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodChannel

object NotificationPreviewChannel {
    fun register(context: Context, messenger: BinaryMessenger) {
        MethodChannel(messenger, "app.closer/notification_preview").setMethodCallHandler { call, result ->
            if (call.method != "clear") {
                result.notImplemented()
                return@setMethodCallHandler
            }
            val manager = context.getSystemService(NotificationManager::class.java)
            // Leave a currently ringing alarm and future scheduled reminders alone.
            for (notice in manager.activeNotifications) {
                if ((notice.notification.flags and Notification.FLAG_ONGOING_EVENT) == 0) manager.cancel(notice.tag, notice.id)
            }
            result.success(null)
        }
    }
}
