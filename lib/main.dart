import 'package:dados/providers/provider_dados.dart';
import 'package:dados/widgets_pantalla_de_inicio/widget_dado.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:home_widget/home_widget.dart';
import 'package:provider/provider.dart';

import 'core/mi_material_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  HomeWidget.registerInteractivityCallback(dadosBackgroundCallback);
  await SystemChrome.setEnabledSystemUIMode(
  SystemUiMode.immersiveSticky,);
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<ProviderDados>(create: (_) => ProviderDados()),
      ],
      child: const MiMaterialApp(),
    ),
  );
}
