# 🎲 Roll It Again

Aplicación móvil para tirar dados de rol, hecha con **Flutter**. Siete dados, animación de tirada, tema claro/oscuro y tirada al agitar el móvil.

> Proyecto personal para practicar desarrollo móvil multiplataforma, gestión de estado con Provider, animaciones y uso de sensores.

## Capturas

<!-- Sustituye estas rutas por tus capturas (por ejemplo, en docs/capturas/) -->
| Pantalla principal | Tirada en curso | Tema oscuro |
|---|---|---|
| ![Pantalla principal](docs/capturas/principal.png) | ![Tirada](docs/capturas/tirada.png) | ![Tema oscuro](docs/capturas/oscuro.png) |

## Funciones

- **Siete dados:** d4, d6, d8, d10, d12, d20 y d100.
- **Animación de tirada:** el dado gira y cambia de escala mostrando caras aleatorias antes del resultado final. Se nota cada tirada aunque salga el mismo número dos veces seguidas.
- **Tirada al agitar el móvil:** usa el acelerómetro con `sensors_plus`. Una agitación larga cuenta como una sola tirada y no se activa con cualquier movimiento.
- **Tema claro y oscuro.**
- **Dados con reglas propias:** el d10 da resultados de 0 a 9 y el d100 da decenas (0, 10… 90).

## Próximos pasos

- [ ] Widgets en la pantalla de inicio, uno por dado, para tirar sin abrir la app. <!-- Ajusta si ya lo tienes terminado -->

## Tecnologías

- [Flutter](https://flutter.dev/) y Dart
- [Provider](https://pub.dev/packages/provider) para la gestión de estado
- [sensors_plus](https://pub.dev/packages/sensors_plus) para detectar la agitación del móvil

## Descarga

Puedes probar la app en Android descargando el APK desde la sección [Releases](https://github.com/BrekkerCJ/Roll-It-Again/releases).

## Ejecutar el proyecto

Necesitas tener instalado el [SDK de Flutter](https://docs.flutter.dev/get-started/install) y un móvil o emulador.

```bash
git clone https://github.com/BrekkerCJ/Roll-It-Again.git
cd Roll-It-Again
flutter pub get
flutter run
```

Para generar el APK:

```bash
flutter build apk --release
```

El archivo queda en `build/app/outputs/flutter-apk/app-release.apk`.

## Estructura del proyecto

```
lib/              Código de la aplicación (pantallas y estado con Provider)
assets/imagenes/  Recursos gráficos
android/ ios/     Proyectos nativos de cada plataforma
```

## Autor

**Carlos Javier Ares Seijido**, estudiante de 2º de Desarrollo de Aplicaciones Multiplataforma.
GitHub: [@BrekkerCJ](https://github.com/BrekkerCJ)

## Licencia

Este proyecto se distribuye bajo la licencia incluida en el archivo [LICENSE](LICENSE).
