package com.medtracker.medication_tracker

import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.SharedPreferences
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetLaunchIntent
import es.antonborri.home_widget.HomeWidgetProvider

class MedicationWidgetProvider : HomeWidgetProvider() {
    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences,
    ) {
        appWidgetIds.forEach { widgetId ->
            val heading = widgetData.getString(
                "widget_heading",
                context.getString(R.string.widget_title),
            ) ?: context.getString(R.string.widget_title)
            val name = widgetData.getString(
                "widget_name",
                context.getString(R.string.widget_empty_title),
            ) ?: context.getString(R.string.widget_empty_title)
            val detail = widgetData.getString(
                "widget_detail",
                context.getString(R.string.widget_empty_detail),
            ) ?: context.getString(R.string.widget_empty_detail)
            val views = RemoteViews(
                context.packageName,
                R.layout.medication_widget,
            ).apply {
                setOnClickPendingIntent(
                    R.id.widget_container,
                    HomeWidgetLaunchIntent.getActivity(
                        context,
                        MainActivity::class.java,
                    ),
                )
                setTextViewText(R.id.widget_heading, heading)
                setTextViewText(R.id.widget_name, name)
                setTextViewText(R.id.widget_detail, detail)
            }
            appWidgetManager.updateAppWidget(widgetId, views)
        }
    }
}
