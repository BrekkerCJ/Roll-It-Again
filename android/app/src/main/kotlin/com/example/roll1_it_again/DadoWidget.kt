package com.example.roll1_it_again

import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.SharedPreferences
import android.content.res.Configuration
import android.graphics.Color
import android.net.Uri
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetBackgroundIntent
import es.antonborri.home_widget.HomeWidgetProvider

abstract class DadoWidget(private val tipo: String) : HomeWidgetProvider() {

    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences
    ) {
        appWidgetIds.forEach { id ->

            val views = RemoteViews(
                context.packageName,
                R.layout.widget_dado
            )

            // Obtener el resultado del dado
            val resultado = widgetData.getInt("resultado_$tipo", 0)

            val nombre = if (resultado == 0) {
                tipo
            } else {
                "${tipo}_$resultado"
            }

            // Android selecciona automáticamente drawable o drawable-night
            val resId = context.resources.getIdentifier(
                nombre,
                "drawable",
                context.packageName
            )

            if (resId != 0) {
                views.setImageViewResource(
                    R.id.imagen_dado,
                    resId
                )
            }

            // Detectar el tema actual de Android
            val esOscuro = (
                context.resources.configuration.uiMode and
                Configuration.UI_MODE_NIGHT_MASK
            ) == Configuration.UI_MODE_NIGHT_YES

            // Fondo contrario al color del dado
            val colorFondo = if (esOscuro) {
                Color.BLACK
            } else {
                Color.WHITE
            }

            views.setInt(
                R.id.widget_container,
                "setBackgroundColor",
                colorFondo
            )

            // Acción al pulsar el widget
            val intent = HomeWidgetBackgroundIntent.getBroadcast(
                context,
                Uri.parse("dados://tirar?dado=$tipo")
            )

            views.setOnClickPendingIntent(
                R.id.imagen_dado,
                intent
            )

            appWidgetManager.updateAppWidget(id, views)
        }
    }
}