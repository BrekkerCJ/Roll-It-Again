import 'dart:async';
import 'dart:math';

import 'package:dados/providers/provider_dados.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sensors_plus/sensors_plus.dart';

class UnDado extends StatefulWidget {
  const UnDado({super.key});

  @override
  State<UnDado> createState() => _UnDadoState();
}

class _UnDadoState extends State<UnDado> with SingleTickerProviderStateMixin {
  String? dado;
  bool tirando = false;

  // Un solo reloj para el giro y las caras
  static const int _pasos = 10; // caras falsas durante la tirada
  static const Duration _duracionTirada = Duration(milliseconds: 900);

  late final AnimationController _controller;
  late final Animation<double> _curva;

  final _rnd = Random();
  final dados = ["d4", "d6", "d8", "d10", "d100", "d12", "d20"];

  // Datos de la tirada en curso (los usa el listener)
  int _ultimoPaso = -1;
  String _tipoActual = "d6";
  int _carasActuales = 6;
  bool _oscuroActual = false;

  // ---------- Detección de agitación ----------
  // Ajusta estos valores para cambiar la sensibilidad
  static const double _umbralShake = 15.0; // más alto = más fuerza necesaria
  static const int _golpesNecesarios = 3; // sacudidas dentro de la ventana
  static const Duration _ventanaGolpes = Duration(milliseconds: 600);
  static const Duration _bloqueoTrasShake = Duration(milliseconds: 1500);
  static const Duration _bloqueoTrasTirada = Duration(milliseconds: 800);

  StreamSubscription<dynamic>? _subAcel;
  int _golpes = 0;
  DateTime? _primerGolpe;
  DateTime? _bloqueadoHasta;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: _duracionTirada,
      value: 1, // empieza "terminado": sin animación al abrir la pantalla
    );
    _curva = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic, // el giro frena al final
    );
    _controller.addListener(_alAvanzar);

    _iniciarSensor();
  }

  @override
  void dispose() {
    _subAcel?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _iniciarSensor() {
    // Primero intenta el sensor lineal (sin gravedad)
    _subAcel = userAccelerometerEventStream().listen(
      (e) => _procesarFuerza(sqrt(e.x * e.x + e.y * e.y + e.z * e.z)),
      onError: (_) {
        // Si no existe, usa el acelerómetro normal restando la gravedad
        _subAcel?.cancel();
        _subAcel = accelerometerEventStream().listen(
          (e) {
            final magnitud = sqrt(e.x * e.x + e.y * e.y + e.z * e.z);
            _procesarFuerza((magnitud - 9.81).abs());
          },
          onError: (e) => debugPrint('Sensor no disponible: $e'),
        );
      },
    );
  }

  void _procesarFuerza(double fuerza) {
    final ahora = DateTime.now();

    // Tirada en curso o enfriamiento: ignorar todo
    if (tirando) return;
    if (_bloqueadoHasta != null && ahora.isBefore(_bloqueadoHasta!)) return;

    if (fuerza < _umbralShake) return;

    // Reinicia el conteo si el primer golpe ya es demasiado viejo
    if (_primerGolpe == null ||
        ahora.difference(_primerGolpe!) > _ventanaGolpes) {
      _primerGolpe = ahora;
      _golpes = 0;
    }

    _golpes++;

    if (_golpes >= _golpesNecesarios) {
      _golpes = 0;
      _primerGolpe = null;
      _bloqueadoHasta = ahora.add(_bloqueoTrasShake);
      _tirarPorAgitacion();
    }
  }

  void _tirarPorAgitacion() {
    if (!mounted) return;
    final provider = context.read<ProviderDados>();
    final oscuro = Theme.of(context).brightness == Brightness.dark;
    tirar(provider, oscuro);
  }

  // Cambia la cara falsa a intervalos regulares del mismo controlador
  void _alAvanzar() {
    if (!tirando) return;

    final paso = (_controller.value * _pasos).floor().clamp(0, _pasos - 1);

    if (paso != _ultimoPaso) {
      _ultimoPaso = paso;

      int falsa;

      switch (_tipoActual) {
        case "d10":
          falsa = _rnd.nextInt(10);
          break;

        case "d100":
          falsa = _rnd.nextInt(10) * 10;
          break;

        default:
          falsa = _rnd.nextInt(_carasActuales) + 1;
      }

      setState(() {
        dado = rutaCara(_tipoActual, falsa, _oscuroActual);
      });
    }
  }

  String rutaImagen(String dado, bool oscuro) {
    return oscuro
        ? "assets/imagenes/${dado}_B.png"
        : "assets/imagenes/$dado.png";
  }

  String rutaCara(String tipo, int cara, bool oscuro) {
    return oscuro
        ? "assets/imagenes/dados/$tipo/${cara}_B.png"
        : "assets/imagenes/dados/$tipo/$cara.png";
  }

  Future<void> tirar(ProviderDados provider, bool oscuro) async {
    if (tirando) return; // ignora toques mientras rueda

    _tipoActual = dados[provider.dadoSeleccionado];
    _carasActuales = int.parse(_tipoActual.substring(1)); // "d20" -> 20
    _oscuroActual = oscuro;
    _ultimoPaso = -1;

    setState(() => tirando = true);

    // Giro y caras avanzan juntos; termina todo en el mismo instante
    await _controller.forward(from: 0);

    // Resultado real: una sola llamada al provider
    if (!mounted) return;
    setState(() {
      dado = getResultado(context: context, provider: provider);
      tirando = false;
    });

    // Si sigues agitando al acabar, no se admite otra tirada enseguida
    _bloqueadoHasta = DateTime.now().add(_bloqueoTrasTirada);
    _golpes = 0;
    _primerGolpe = null;

    debugPrint(dado);
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProviderDados>();
    final oscuro = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tira un dado'),
        backgroundColor: const Color.fromARGB(255, 255, 0, 0),
        automaticallyImplyLeading: false,
        actions: [
          DropdownButton<int>(
            value: provider.dadoSeleccionado,
            underline: const SizedBox(),
            items: List.generate(
              dados.length,
              (index) => DropdownMenuItem<int>(
                value: index,
                child: Center(
                  child: Image.asset(
                    rutaImagen(dados[index], oscuro),
                    width: 25,
                  ),
                ),
              ),
            ),
            onChanged: tirando
                ? null
                : (nuevoDado) {
                    if (nuevoDado != null) {
                      provider.seleccionarDado(nuevoDado);
                      setState(() {
                        dado = null;
                      });
                    }
                  },
          ),
          IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: const Icon(Icons.home_rounded),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () => tirar(provider, oscuro),
              child: AnimatedBuilder(
                animation: _curva,
                builder: (context, child) {
                  final valor = _curva.value;
                  return Transform.rotate(
                    angle: (1 - valor) * 4 * pi, // dos vueltas completas
                    child: Transform.scale(
                      scale: 0.6 + 0.4 * valor,
                      child: child,
                    ),
                  );
                },
                child: Image.asset(
                  dado ?? rutaImagen(dados[provider.dadoSeleccionado], oscuro),
                  fit: BoxFit.contain,
                  gaplessPlayback: true,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

String getResultado({
  required BuildContext context,
  required ProviderDados provider,
}) {
  final oscuro = Theme.of(context).brightness == Brightness.dark;

  provider.tirarUnDado();

  final tipoDado = [
    "d4",
    "d6",
    "d8",
    "d10",
    "d100",
    "d12",
    "d20",
  ][provider.dadoSeleccionado];

  final resultado = provider.resultadoUnDado!;

  return oscuro
      ? "assets/imagenes/dados/$tipoDado/${resultado}_B.png"
      : "assets/imagenes/dados/$tipoDado/$resultado.png";
}
