#!/bin/bash
PKG="com.example.roll1_it_again"   # <-- CAMBIA ESTO por tu applicationId
RES=android/app/src/main/res
KT=android/app/src/main/kotlin/${PKG//./\/}
DADOS="d4 d6 d8 d10 d12 d20 d100"

mkdir -p $RES/drawable $RES/drawable-night $RES/xml $RES/layout $RES/raw $KT

# 1) Imágenes: dado base y caras (claro -> drawable, oscuro -> drawable-night)
for d in $DADOS; do
  cp "assets/imagenes/$d.png"    "$RES/drawable/$d.png"
  cp "assets/imagenes/${d}_B.png" "$RES/drawable-night/$d.png"
  for f in assets/imagenes/dados/$d/*.png; do
    n=$(basename "$f" .png)
    case "$n" in
      *_B) cp "$f" "$RES/drawable-night/${d}_${n%_B}.png" ;;
      *)   cp "$f" "$RES/drawable/${d}_${n}.png" ;;
    esac
  done
done

# 2) Layout común
cat > $RES/layout/widget_dado.xml <<'EOF'
<?xml version="1.0" encoding="utf-8"?>
<FrameLayout xmlns:android="http://schemas.android.com/apk/res/android"
    android:layout_width="match_parent"
    android:layout_height="match_parent"
    android:padding="4dp">
    <ImageView
        android:id="@+id/imagen_dado"
        android:layout_width="match_parent"
        android:layout_height="match_parent"
        android:scaleType="fitCenter"
        android:contentDescription="Dado" />
</FrameLayout>
EOF

# 3) Evita que el optimizador borre los drawables usados por nombre
cat > $RES/raw/keep.xml <<'EOF'
<?xml version="1.0" encoding="utf-8"?>
<resources xmlns:tools="http://schemas.android.com/tools"
    tools:keep="@drawable/d*" />
EOF

# 4) Clase base en Kotlin
cat > $KT/DadoWidget.kt <<EOF
package $PKG

import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.SharedPreferences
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
            val views = RemoteViews(context.packageName, R.layout.widget_dado)

            val resultado = widgetData.getInt("resultado_\$tipo", 0)
            val nombre = if (resultado == 0) tipo else "\${tipo}_\$resultado"
            val resId = context.resources.getIdentifier(nombre, "drawable", context.packageName)
            if (resId != 0) views.setImageViewResource(R.id.imagen_dado, resId)

            val intent = HomeWidgetBackgroundIntent.getBroadcast(
                context, Uri.parse("dados://tirar?dado=\$tipo")
            )
            views.setOnClickPendingIntent(R.id.imagen_dado, intent)

            appWidgetManager.updateAppWidget(id, views)
        }
    }
}
EOF

# 5) Un widget (clase + info XML) por dado
: > manifest_snippet.xml
for d in $DADOS; do
  N="D${d:1}"

  cat > $KT/${N}Widget.kt <<EOF
package $PKG

class ${N}Widget : DadoWidget("$d")
EOF

  cat > $RES/xml/dado_${d}_info.xml <<'EOF'
<?xml version="1.0" encoding="utf-8"?>
<appwidget-provider xmlns:android="http://schemas.android.com/apk/res/android"
    android:minWidth="110dp"
    android:minHeight="110dp"
    android:targetCellWidth="2"
    android:targetCellHeight="2"
    android:updatePeriodMillis="0"
    android:initialLayout="@layout/widget_dado"
    android:resizeMode="horizontal|vertical"
    android:widgetCategory="home_screen" />
EOF

  cat >> manifest_snippet.xml <<EOF
<receiver android:name=".${N}Widget" android:exported="true">
    <intent-filter>
        <action android:name="android.appwidget.action.APPWIDGET_UPDATE" />
    </intent-filter>
    <meta-data android:name="android.appwidget.provider"
        android:resource="@xml/dado_${d}_info" />
</receiver>

EOF
done

echo "Hecho. Pega manifest_snippet.xml en el AndroidManifest (ver paso 4)."