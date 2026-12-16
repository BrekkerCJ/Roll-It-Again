import 'dart:math';
import 'package:home_widget/home_widget.dart';

int _resultadoAleatorio(String tipo, Random rnd) {
  switch (tipo) {
    case 'd10':
      return rnd.nextInt(10); // 0-9
    case 'd100':
      return rnd.nextInt(10) * 10; // 0, 10, ..., 90
    default:
      final caras = int.parse(tipo.substring(1));
      return rnd.nextInt(caras) + 1;
  }
}

@pragma('vm:entry-point')
Future<void> dadosBackgroundCallback(Uri? uri) async {
  if (uri == null || uri.host != 'tirar') return;

  final tipo = uri.queryParameters['dado'] ?? 'd6'; // "d20"
  final nombreWidget = 'D${tipo.substring(1)}Widget'; // "D20Widget"
  final rnd = Random();

  Future<void> mostrar(int cara) async {
    await HomeWidget.saveWidgetData<int>('resultado_$tipo', cara);
    await HomeWidget.updateWidget(androidName: nombreWidget);
  }

  // Caras falsas que van frenando, para que se vea que ha rodado
  for (var i = 0; i < 6; i++) {
    await mostrar(_resultadoAleatorio(tipo, rnd));
    await Future.delayed(Duration(milliseconds: 80 + i * 40));
  }

  // Resultado real
  await mostrar(_resultadoAleatorio(tipo, rnd));
}