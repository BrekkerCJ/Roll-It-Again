import 'package:dados/providers/provider_dados.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Tablero extends StatelessWidget {
  const Tablero({super.key, ordenar});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProviderDados>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 255, 0, 0),
        automaticallyImplyLeading: false,
        titleSpacing: 5,
        title: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(width: 5),
              if (provider.d4 > 0) ...[
                Image.asset(
                  Theme.of(context).brightness == Brightness.dark
                      ? "assets/imagenes/d4_B.png"
                      : "assets/imagenes/d4.png",
                  width: 25,
                  //height: 25,
                  fit: BoxFit.contain,
                ),
                Text("${provider.d4}"),
                const SizedBox(width: 10),
              ],
              if (provider.d6 > 0) ...[
                Image.asset(
                  Theme.of(context).brightness == Brightness.dark
                      ? "assets/imagenes/d6_B.png"
                      : "assets/imagenes/d6.png",
                  width: 25,
                  //height: 25,
                  fit: BoxFit.contain,
                ),
                Text("${provider.d6}"),
                const SizedBox(width: 10),
              ],
              if (provider.d8 > 0) ...[
                Image.asset(
                  Theme.of(context).brightness == Brightness.dark
                      ? "assets/imagenes/d8_B.png"
                      : "assets/imagenes/d8.png",
                  width: 25,
                  //height: 25,
                  fit: BoxFit.contain,
                ),
                Text("${provider.d8}"),
                const SizedBox(width: 10),
              ],
              if (provider.d10 > 0) ...[
                Image.asset(
                  Theme.of(context).brightness == Brightness.dark
                      ? "assets/imagenes/d10_B.png"
                      : "assets/imagenes/d10.png",
                  width: 25,
                  //height: 25,
                  fit: BoxFit.contain,
                ),
                Text("${provider.d10}"),
                const SizedBox(width: 10),
              ],
              if (provider.d100 > 0) ...[
                Image.asset(
                  Theme.of(context).brightness == Brightness.dark
                      ? "assets/imagenes/d100_B.png"
                      : "assets/imagenes/d100.png",
                  width: 25,
                  //height: 25,
                  fit: BoxFit.contain,
                ),
                Text("${provider.d100}"),
                const SizedBox(width: 10),
              ],
              if (provider.d12 > 0) ...[
                Image.asset(
                  Theme.of(context).brightness == Brightness.dark
                      ? "assets/imagenes/d12_B.png"
                      : "assets/imagenes/d12.png",
                  width: 25,
                  //height: 25,
                  fit: BoxFit.contain,
                ),
                Text("${provider.d12}"),
                const SizedBox(width: 10),
              ],
              if (provider.d20 > 0) ...[
                Image.asset(
                  Theme.of(context).brightness == Brightness.dark
                      ? "assets/imagenes/d20_B.png"
                      : "assets/imagenes/d20.png",
                  width: 25,
                  //height: 25,
                  fit: BoxFit.contain,
                ),
                Text("${provider.d20}"),
              ],
            ],
          ),
        ),
        actions: [
          GestureDetector(
            onTap: () {
              //if (provider.dadosTotales > 0) {
                Navigator.pop(context);
              //}
            },
            child: Container(
              margin: EdgeInsets.only(left: 10, right: 10, bottom: 20, top: 10),
              child: Align(
                alignment: AlignmentGeometry.center,
                child: Text(
                  "Elegir dados",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              children: [
                if (provider.d4 > 0) ...[
                  _d4(context: context, provider: provider),
                  const SizedBox(height: 20),
                ],
                if (provider.d6 > 0) ...[
                  _d6(context: context, provider: provider),
                  const SizedBox(height: 20),
                ],
                if (provider.d8 > 0) ...[
                  _d8(context: context, provider: provider),
                  const SizedBox(height: 20),
                ],
                if (provider.d10 > 0) ...[
                  _d10(context: context, provider: provider),
                  const SizedBox(height: 20),
                ],
                if (provider.d100 > 0) ...[
                  _d100(context: context, provider: provider),
                  const SizedBox(height: 20),
                ],
                if (provider.d12 > 0) ...[
                  _d12(context: context, provider: provider),
                  const SizedBox(height: 20),
                ],
                if (provider.d20 > 0) ...[
                  _d20(context: context, provider: provider),
                ],
              ],
            ),
          ),
          GestureDetector(
            onTap: () {
              provider.cambiarOrdenar();
            },
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(90),
                color: provider.ordenar
                    ? const Color.fromARGB(255, 0, 200, 0)
                    : const Color.fromARGB(255, 255, 0, 0),
              ),
              width: double.infinity,
              height: 40,
              margin: EdgeInsets.only(left: 10, right: 10, bottom: 20, top: 10),
              child: Align(
                alignment: AlignmentGeometry.center,
                child: Text(
                  provider.ordenar
                      ? "ordenar: activado"
                      : "ordenar: desactivado",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

Widget _d4({required BuildContext context, required ProviderDados provider}) =>
    Card(
      elevation: 6,
      shadowColor: Theme.of(context).colorScheme.onSurface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Row(
        children: [
          Expanded(
            child: ListTile(
              leading: Image.asset(Theme.of(context).brightness == Brightness.dark
                      ? "assets/imagenes/d4_B.png"
                      : "assets/imagenes/d4.png"),
              title: Wrap(
                spacing: 5,
                children: provider.resultadosD4.asMap().entries.map((entry) {
                  final index = entry.key;
                  final resultado = entry.value;

                  return Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "$resultado",
                        style: TextStyle(
                          color: resultado == 1
                              ? Colors.red
                              : resultado == 4
                              ? Colors.green
                              : Theme.of(context).colorScheme.onSurface,
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                      if (index < provider.resultadosD4.length - 1)
                        Text(
                          " -",
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.onSurface,
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),
                    ],
                  );
                }).toList(),
              ),
            ),
          ),
          Center(
            child: GestureDetector(
              onTap: () {
                provider.resultadosD4.clear();
                provider.tirarD4s(ordenar: provider.ordenar);
              },
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(90),
                  color: const Color.fromARGB(255, 255, 0, 0),
                ),
                width: 110,
                height: 40,
                margin: EdgeInsets.only(right: 10, bottom: 5, top: 5),
                alignment: Alignment.center,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    "Tirar",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
Widget _d6({required BuildContext context, required ProviderDados provider}) =>
    Card(
      elevation: 6,
      shadowColor: Theme.of(context).colorScheme.onSurface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Row(
        children: [
          Expanded(
            child: ListTile(
              leading: Image.asset(Theme.of(context).brightness == Brightness.dark
                      ? "assets/imagenes/d6_B.png"
                      : "assets/imagenes/d6.png"),
              title: Wrap(
                spacing: 5,
                children: provider.resultadosD6.asMap().entries.map((entry) {
                  final index = entry.key;
                  final resultado = entry.value;

                  return Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "$resultado",
                        style: TextStyle(
                          color: resultado == 1
                              ? Colors.red
                              : resultado == 6
                              ? Colors.green
                              : Theme.of(context).colorScheme.onSurface,
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                      if (index < provider.resultadosD6.length - 1)
                        Text(
                          " -",
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.onSurface,
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),
                    ],
                  );
                }).toList(),
              ),
            ),
          ),
          Center(
            child: GestureDetector(
              onTap: () {
                provider.resultadosD6.clear();
                provider.tirarD6s(ordenar: provider.ordenar);
              },
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(90),
                  color: const Color.fromARGB(255, 255, 0, 0),
                ),
                width: 110,
                height: 40,
                margin: EdgeInsets.only(right: 10, bottom: 5, top: 5),
                alignment: Alignment.center,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    "Tirar",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
Widget _d8({required BuildContext context, required ProviderDados provider}) =>
    Card(
      elevation: 6,
      shadowColor: Theme.of(context).colorScheme.onSurface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Row(
        children: [
          Expanded(
            child: ListTile(
              leading: Image.asset(Theme.of(context).brightness == Brightness.dark
                      ? "assets/imagenes/d8_B.png"
                      : "assets/imagenes/d8.png"),
              title: Wrap(
                spacing: 5,
                children: provider.resultadosD8.asMap().entries.map((entry) {
                  final index = entry.key;
                  final resultado = entry.value;

                  return Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "$resultado",
                        style: TextStyle(
                          color: resultado == 1
                              ? Colors.red
                              : resultado == 8
                              ? Colors.green
                              : Theme.of(context).colorScheme.onSurface,
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                      if (index < provider.resultadosD8.length - 1)
                        Text(
                          " -",
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.onSurface,
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),
                    ],
                  );
                }).toList(),
              ),
            ),
          ),
          Center(
            child: GestureDetector(
              onTap: () {
                provider.resultadosD8.clear();
                provider.tirarD8s(ordenar: provider.ordenar);
              },
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(90),
                  color: const Color.fromARGB(255, 255, 0, 0),
                ),
                width: 110,
                height: 40,
                margin: EdgeInsets.only(right: 10, bottom: 5, top: 5),
                alignment: Alignment.center,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    "Tirar",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
Widget _d10({required BuildContext context, required ProviderDados provider}) =>
    Card(
      elevation: 6,
      shadowColor: Theme.of(context).colorScheme.onSurface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Row(
        children: [
          Expanded(
            child: ListTile(
              leading: Image.asset(Theme.of(context).brightness == Brightness.dark
                      ? "assets/imagenes/d10_B.png"
                      : "assets/imagenes/d10.png"),
              title: Wrap(
                spacing: 5,
                children: provider.resultadosD10.asMap().entries.map((entry) {
                  final index = entry.key;
                  final resultado = entry.value;

                  return Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "$resultado",
                        style: TextStyle(
                          color: resultado == 1
                              ? Colors.red
                              : resultado == 0
                              ? Colors.green
                              : Theme.of(context).colorScheme.onSurface,
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                      if (index < provider.resultadosD10.length - 1)
                        Text(
                          " -",
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.onSurface,
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),
                    ],
                  );
                }).toList(),
              ),
            ),
          ),
          Center(
            child: GestureDetector(
              onTap: () {
                provider.resultadosD10.clear();
                provider.tirarD10s(ordenar: provider.ordenar);
              },
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(90),
                  color: const Color.fromARGB(255, 255, 0, 0),
                ),
                width: 110,
                height: 40,
                margin: EdgeInsets.only(right: 10, bottom: 5, top: 5),
                alignment: Alignment.center,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    "Tirar",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
Widget _d12({required BuildContext context, required ProviderDados provider}) =>
    Card(
      elevation: 6,
      shadowColor: Theme.of(context).colorScheme.onSurface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Row(
        children: [
          Expanded(
            child: ListTile(
              leading: Image.asset(Theme.of(context).brightness == Brightness.dark
                      ? "assets/imagenes/d12_B.png"
                      : "assets/imagenes/d12.png"),
              title: Wrap(
                spacing: 5,
                children: provider.resultadosD12.asMap().entries.map((entry) {
                  final index = entry.key;
                  final resultado = entry.value;

                  return Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "$resultado",
                        style: TextStyle(
                          color: resultado == 1
                              ? Colors.red
                              : resultado == 12
                              ? Colors.green
                              : Theme.of(context).colorScheme.onSurface,
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                      if (index < provider.resultadosD12.length - 1)
                        Text(
                          " -",
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.onSurface,
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),
                    ],
                  );
                }).toList(),
              ),
            ),
          ),
          Center(
            child: GestureDetector(
              onTap: () {
                provider.resultadosD12.clear();
                provider.tirarD12s(ordenar: provider.ordenar);
              },
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(90),
                  color: const Color.fromARGB(255, 255, 0, 0),
                ),
                width: 110,
                height: 40,
                margin: EdgeInsets.only(right: 10, bottom: 5, top: 5),
                alignment: Alignment.center,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    "Tirar",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
Widget _d20({required BuildContext context, required ProviderDados provider}) =>
    Card(
      elevation: 6,
      shadowColor: Theme.of(context).colorScheme.onSurface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Row(
        children: [
          Expanded(
            child: ListTile(
              leading: Image.asset(Theme.of(context).brightness == Brightness.dark
                      ? "assets/imagenes/d20_B.png"
                      : "assets/imagenes/d20.png"),
              title: Wrap(
                spacing: 5,
                children: provider.resultadosD20.asMap().entries.map((entry) {
                  final index = entry.key;
                  final resultado = entry.value;

                  return Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "$resultado",
                        style: TextStyle(
                          color: resultado == 1
                              ? Colors.red
                              : resultado == 20
                              ? Colors.green
                              : Theme.of(context).colorScheme.onSurface,
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                      if (index < provider.resultadosD20.length - 1)
                        Text(
                          " -",
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.onSurface,
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),
                    ],
                  );
                }).toList(),
              ),
            ),
          ),
          Center(
            child: GestureDetector(
              onTap: () {
                provider.resultadosD20.clear();
                provider.tirarD20s(ordenar: provider.ordenar);
              },
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(90),
                  color: const Color.fromARGB(255, 255, 0, 0),
                ),
                width: 110,
                height: 40,
                margin: EdgeInsets.only(right: 10, bottom: 5, top: 5),
                alignment: Alignment.center,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    "Tirar",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
Widget _d100({
  required BuildContext context,
  required ProviderDados provider,
}) => Card(
  elevation: 6,
  shadowColor: Theme.of(context).colorScheme.onSurface,
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
  child: Row(
    children: [
      Expanded(
        child: ListTile(
          leading: Image.asset(Theme.of(context).brightness == Brightness.dark
                      ? "assets/imagenes/d100_B.png"
                      : "assets/imagenes/d100.png"),
          title: Wrap(
            spacing: 5,
            children: provider.resultadosD100.asMap().entries.map((entry) {
              final index = entry.key;
              final resultado = entry.value;

              return Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    resultado == 0 ? "00" : "$resultado",
                    style: TextStyle(
                      color: resultado == 90
                          ? Colors.red
                          : resultado == 00
                          ? Colors.green
                          : Theme.of(context).colorScheme.onSurface,
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),
                  if (index < provider.resultadosD100.length - 1)
                    Text(
                      " -",
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onSurface,
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                ],
              );
            }).toList(),
          ),
        ),
      ),
      Center(
        child: GestureDetector(
          onTap: () {
            provider.resultadosD100.clear();
            provider.tirarD100s(ordenar: provider.ordenar);
          },
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(90),
              color: const Color.fromARGB(255, 255, 0, 0),
            ),
            width: 110,
            height: 40,
            margin: EdgeInsets.only(right: 10, bottom: 5, top: 5),
            alignment: Alignment.center,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                "Tirar",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ),
      ),
    ],
  ),
);
