package com.duosy.app

import android.app.Activity
import android.app.ActivityManager
import android.app.NotificationManager
import android.content.ActivityNotFoundException
import android.content.Intent
import android.net.Uri
import android.os.Build
import android.os.PowerManager
import android.provider.Settings
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodChannel

/** Read-only diagnostics. Settings open only after an explicit user tap. */
object WidgetDiagnosticsChannel {
    fun register(activity: Activity, messenger: BinaryMessenger) {
        fun launch(intent: Intent): Boolean = try {
            activity.startActivity(intent)
            true
        } catch (_: ActivityNotFoundException) {
            false
        } catch (_: SecurityException) {
            false
        }

        fun details() = launch(Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS, Uri.parse("package:${activity.packageName}")))

        MethodChannel(messenger, "app.closer/widget_diagnostics").setMethodCallHandler { call, result ->
            when (call.method) {
                "status" -> try {
                    val power = activity.getSystemService(PowerManager::class.java)
                    val manager = activity.getSystemService(ActivityManager::class.java)
                    result.success(
                        mapOf(
                            "notifications" to activity.getSystemService(NotificationManager::class.java).areNotificationsEnabled(),
                            "batteryExempt" to power.isIgnoringBatteryOptimizations(activity.packageName),
                            "backgroundRestricted" to (Build.VERSION.SDK_INT >= 28 && manager.isBackgroundRestricted),
                            "powerSave" to power.isPowerSaveMode,
                        ),
                    )
                } catch (_: Exception) {
                    result.error("unavailable", "Device status unavailable", null)
                }
                "openNotificationSettings" -> result.success(
                    launch(Intent(Settings.ACTION_APP_NOTIFICATION_SETTINGS).putExtra(Settings.EXTRA_APP_PACKAGE, activity.packageName)) || details(),
                )
                "openBatterySettings" -> {
                    val manager = activity.getSystemService(ActivityManager::class.java)
                    // A background restriction is app-specific; the optimization
                    // list alone cannot fix it. Never request an exemption dialog.
                    val restricted = Build.VERSION.SDK_INT >= 28 && manager.isBackgroundRestricted
                    result.success(
                        (restricted && details()) || launch(Intent(Settings.ACTION_IGNORE_BATTERY_OPTIMIZATION_SETTINGS)) || details(),
                    )
                }
                else -> result.notImplemented()
            }
        }
    }
}
