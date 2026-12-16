import 'package:dados/providers/provider_dados.dart';
import 'package:dados/screens/tablero.dart';
import 'package:dados/screens/un_dado.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ElegirDados extends StatelessWidget {
  final dadosMaximos = 5;
  const ElegirDados({super.key});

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
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              provider.eliminarDados();
            },
            icon: Icon(Icons.refresh),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SizedBox(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: _d4(context: context, provider: provider),
                        ),
                        Expanded(
                          child: _d6(context: context, provider: provider),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: _d8(context: context, provider: provider),
                        ),
                        Expanded(
                          child: _d12(context: context, provider: provider),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: _d10(context: context, provider: provider),
                        ),
                        Expanded(
                          child: _d100(context: context, provider: provider),
                        ),
                      ],
                    ),
                    Center(
                      child: _d20(context: context, provider: provider),
                    ),
                  ],
                ),
              ),
            ),
          ),
          GestureDetector(
            onTap: () {
              provider.resultadosD4.clear();
              provider.resultadosD6.clear();
              provider.resultadosD8.clear();
              provider.resultadosD10.clear();
              provider.resultadosD12.clear();
              provider.resultadosD20.clear();
              provider.resultadosD100.clear();
              if (provider.dadosTotales == 1) {
                if (provider.d4 == 1) {
                  provider.seleccionarDado(0);
                } else if (provider.d6 == 1) {
                  provider.seleccionarDado(1);
                } else if (provider.d8 == 1) {
                  provider.seleccionarDado(2);
                } else if (provider.d10 == 1) {
                  provider.seleccionarDado(3);
                } else if (provider.d12 == 1) {
                  provider.seleccionarDado(5);
                } else if (provider.d20 == 1) {
                  provider.seleccionarDado(6);
                } else if (provider.d100 == 1) {
                  provider.seleccionarDado(4);
                }
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const UnDado()),
                );
              } else if (provider.dadosTotales > 0) {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Tablero()),
                );
              }
            },
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(90),
                color: provider.dadosTotales > 0
                    ? const Color.fromARGB(255, 255, 0, 0)
                    : Colors.grey,
              ),
              width: double.infinity,
              height: 40,
              margin: EdgeInsets.only(left: 10, right: 10, bottom: 20, top: 10),
              child: Align(
                alignment: AlignmentGeometry.center,
                child: Text(
                  "Tirar los dados",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _d4({
    required BuildContext context,
    required ProviderDados provider,
  }) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      Image.asset(
        Theme.of(context).brightness == Brightness.dark
            ? "assets/imagenes/d4_B.png"
            : "assets/imagenes/d4.png",
      ),
      Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text("${provider.d4}", style: TextStyle(fontSize: 20)),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                onPressed: provider.d4 == dadosMaximos
                    ? null
                    : () {
                        provider.anadirD4();
                      },
                icon: Icon(Icons.add, size: 20),
              ),
              IconButton(
                onPressed: provider.d4 == 0
                    ? null
                    : () {
                        provider.quitarD4();
                      },
                icon: Icon(Icons.remove, size: 20),
              ),
            ],
          ),
        ],
      ),
    ],
  );
  Widget _d6({
    required BuildContext context,
    required ProviderDados provider,
  }) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      Image.asset(
        Theme.of(context).brightness == Brightness.dark
            ? "assets/imagenes/d6_B.png"
            : "assets/imagenes/d6.png",
      ),
      Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text("${provider.d6}", style: TextStyle(fontSize: 20)),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                onPressed: provider.d6 == dadosMaximos
                    ? null
                    : () {
                        provider.anadirD6();
                      },
                icon: Icon(Icons.add, size: 20),
              ),
              IconButton(
                onPressed: provider.d6 == 0
                    ? null
                    : () {
                        provider.quitarD6();
                      },
                icon: Icon(Icons.remove, size: 20),
              ),
            ],
          ),
        ],
      ),
    ],
  );
  Widget _d8({
    required BuildContext context,
    required ProviderDados provider,
  }) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      Image.asset(
        Theme.of(context).brightness == Brightness.dark
            ? "assets/imagenes/d8_B.png"
            : "assets/imagenes/d8.png",
      ),
      Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text("${provider.d8}", style: TextStyle(fontSize: 20)),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                onPressed: provider.d8 == dadosMaximos
                    ? null
                    : () {
                        provider.anadirD8();
                      },
                icon: Icon(Icons.add, size: 20),
              ),
              IconButton(
                onPressed: provider.d8 == 0
                    ? null
                    : () {
                        provider.quitarD8();
                      },
                icon: Icon(Icons.remove, size: 20),
              ),
            ],
          ),
        ],
      ),
    ],
  );
  Widget _d10({
    required BuildContext context,
    required ProviderDados provider,
  }) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      Image.asset(
        Theme.of(context).brightness == Brightness.dark
            ? "assets/imagenes/d10_B.png"
            : "assets/imagenes/d10.png",
      ),
      Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text("${provider.d10}", style: TextStyle(fontSize: 20)),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                onPressed: provider.d10 == dadosMaximos
                    ? null
                    : () {
                        provider.anadirD10();
                      },
                icon: Icon(Icons.add, size: 20),
              ),
              IconButton(
                onPressed: provider.d10 == 0
                    ? null
                    : () {
                        provider.quitarD10();
                      },
                icon: Icon(Icons.remove, size: 20),
              ),
            ],
          ),
        ],
      ),
    ],
  );
  Widget _d12({
    required BuildContext context,
    required ProviderDados provider,
  }) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      Image.asset(
        Theme.of(context).brightness == Brightness.dark
            ? "assets/imagenes/d12_B.png"
            : "assets/imagenes/d12.png",
      ),
      Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text("${provider.d12}", style: TextStyle(fontSize: 20)),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                onPressed: provider.d12 == dadosMaximos
                    ? null
                    : () {
                        provider.anadirD12();
                      },
                icon: Icon(Icons.add, size: 20),
              ),
              IconButton(
                onPressed: provider.d12 == 0
                    ? null
                    : () {
                        provider.quitarD12();
                      },
                icon: Icon(Icons.remove, size: 20),
              ),
            ],
          ),
        ],
      ),
    ],
  );
  Widget _d20({
    required BuildContext context,
    required ProviderDados provider,
  }) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      Image.asset(
        Theme.of(context).brightness == Brightness.dark
            ? "assets/imagenes/d20_B.png"
            : "assets/imagenes/d20.png",
      ),
      Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text("${provider.d20}", style: TextStyle(fontSize: 20)),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                onPressed: provider.d20 == dadosMaximos
                    ? null
                    : () {
                        provider.anadirD20();
                      },
                icon: Icon(Icons.add, size: 20),
              ),
              IconButton(
                onPressed: provider.d20 == 0
                    ? null
                    : () {
                        provider.quitarD20();
                      },
                icon: Icon(Icons.remove, size: 20),
              ),
            ],
          ),
        ],
      ),
    ],
  );
  Widget _d100({
    required BuildContext context,
    required ProviderDados provider,
  }) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      Image.asset(
        Theme.of(context).brightness == Brightness.dark
            ? "assets/imagenes/d100_B.png"
            : "assets/imagenes/d100.png",
      ),
      Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text("${provider.d100}", style: TextStyle(fontSize: 20)),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                onPressed: provider.d100 == dadosMaximos
                    ? null
                    : () {
                        provider.anadirD100();
                      },
                icon: Icon(Icons.add, size: 20),
              ),
              IconButton(
                onPressed: provider.d100 == 0
                    ? null
                    : () {
                        provider.quitarD100();
                      },
                icon: Icon(Icons.remove, size: 20),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
