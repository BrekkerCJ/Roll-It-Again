import 'package:dados/screens/pantalla_principal.dart';
import 'package:flutter/material.dart';

class MiMaterialApp extends StatelessWidget {
  const MiMaterialApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(brightness: Brightness.light, useMaterial3: true),

      darkTheme: ThemeData(brightness: Brightness.dark, useMaterial3: true),

      themeMode: ThemeMode.system,
      home: PantallaPrincipal(),
    );
  }
}
