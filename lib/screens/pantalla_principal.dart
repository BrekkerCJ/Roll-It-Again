import 'package:dados/screens/elegir_dados.dart';
import 'package:flutter/material.dart';

class PantallaPrincipal extends StatelessWidget {
  const PantallaPrincipal({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Center(child: const Text('Roll It Again')),
        backgroundColor: const Color.fromARGB(255, 255, 0, 0),
      ),
      body: Center(
        child: GestureDetector(
          onTap: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const ElegirDados()),
            );
          },
          child: Image.asset(Theme.of(context).brightness == Brightness.dark
      ? "assets/imagenes/d20roll_B.png":"assets/imagenes/d20roll.png"),
        ),
      ),
    );
  }
}
