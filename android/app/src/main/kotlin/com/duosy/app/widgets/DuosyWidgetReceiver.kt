package com.duosy.app.widgets

import android.appwidget.AppWidgetManager
import android.content.Context
import android.os.Build
import android.os.Bundle
import androidx.glance.appwidget.GlanceAppWidgetReceiver
import com.duosy.app.work.WidgetRefreshWorker

/**
 * What all Duosy widgets' receivers share. Not home_widget's HomeWidgetGlanceWidgetReceiver: that
 * redraws on the main thread, which can freeze the app.
 */
abstract class DuosyWidgetReceiver : GlanceAppWidgetReceiver() {

    override fun onEnabled(context: Context) {
        super.onEnabled(context)
        WidgetRefreshWorker.schedule(context)
    }

    /** Redraws a resized widget: Glance skips it on Android 12L+, but texts are fitted to the real size. */
    override fun onAppWidgetOptionsChanged(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetId: Int,
        newOptions: Bundle,
    ) {
        // One or the other: a receiver can only go async once.
        if (Build.VERSION.SDK_INT > Build.VERSION_CODES.S) {
            onUpdate(context, appWidgetManager, intArrayOf(appWidgetId))
        } else {
            super.onAppWidgetOptionsChanged(context, appWidgetManager, appWidgetId, newOptions)
        }
    }
}
