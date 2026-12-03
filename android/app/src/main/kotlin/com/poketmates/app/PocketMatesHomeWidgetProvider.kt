package com.poketmates.app

import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.widget.RemoteViews
import org.json.JSONArray

class PocketMatesHomeWidgetProvider : AppWidgetProvider() {

    companion object {
        const val PREFS_NAME = "PocketMatesWidgetPrefs"
        const val ACTION_SHUFFLE = "com.poketmates.app.ACTION_WIDGET_SHUFFLE"

        fun updateAllWidgets(context: Context) {
            val manager = AppWidgetManager.getInstance(context)
            val ids = manager.getAppWidgetIds(
                ComponentName(context, PocketMatesHomeWidgetProvider::class.java)
            )
            for (id in ids) {
                updateWidget(context, manager, id)
            }
        }

        fun updateWidget(
            context: Context,
            appWidgetManager: AppWidgetManager,
            appWidgetId: Int
        ) {
            val prefs = context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
            val badge = prefs.getString("pm_widget_badge", "DAILY VOCAB") ?: "DAILY VOCAB"
            val title = prefs.getString("pm_widget_title", "Resilient") ?: "Resilient"
            val subtitle = prefs.getString(
                "pm_widget_subtitle",
                "തളരാത്ത മനസ്സുള്ള • She stayed resilient."
            ) ?: "തളരാത്ത മനസ്സുള്ള • She stayed resilient."

            val views = RemoteViews(context.packageName, R.layout.pocket_mates_home_widget)
            views.setTextViewText(R.id.pm_widget_badge, "POKETMATES • $badge")
            views.setTextViewText(R.id.pm_widget_title, title)
            views.setTextViewText(R.id.pm_widget_subtitle, subtitle)

            // Tap card -> open app
            val launchIntent = Intent(context, MainActivity::class.java).apply {
                flags = Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP
            }
            val openPending = PendingIntent.getActivity(
                context,
                0,
                launchIntent,
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
            )
            views.setOnClickPendingIntent(R.id.pm_widget_root, openPending)

            // Tap Next -> shuffle locally from stored JSON
            val shuffleIntent = Intent(context, PocketMatesHomeWidgetProvider::class.java).apply {
                action = ACTION_SHUFFLE
            }
            val shufflePending = PendingIntent.getBroadcast(
                context,
                appWidgetId,
                shuffleIntent,
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
            )
            views.setOnClickPendingIntent(R.id.pm_widget_shuffle_btn, shufflePending)

            appWidgetManager.updateAppWidget(appWidgetId, views)
        }
    }

    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray
    ) {
        for (appWidgetId in appWidgetIds) {
            updateWidget(context, appWidgetManager, appWidgetId)
        }
    }

    override fun onReceive(context: Context, intent: Intent) {
        super.onReceive(context, intent)
        if (intent.action == ACTION_SHUFFLE) {
            val prefs = context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
            val jsonStr = prefs.getString("pm_widget_items_json", "[]") ?: "[]"
            try {
                val arr = JSONArray(jsonStr)
                if (arr.length() > 0) {
                    val nextIdx = (prefs.getInt("pm_widget_index", 0) + 1) % arr.length()
                    val obj = arr.getJSONObject(nextIdx)
                    prefs.edit()
                        .putInt("pm_widget_index", nextIdx)
                        .putString("pm_widget_badge", obj.optString("badge", "DAILY VOCAB"))
                        .putString("pm_widget_title", obj.optString("title", "PoketMates"))
                        .putString("pm_widget_subtitle", obj.optString("subtitle", ""))
                        .apply()
                }
            } catch (_: Exception) {
            }
            updateAllWidgets(context)
        }
    }
}
