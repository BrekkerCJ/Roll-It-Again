import 'dart:math';

import 'package:flutter/material.dart';

class ProviderDados extends ChangeNotifier {
  int? resultadoUnDado;
  int _dadoSeleccionado = 0;
  bool _ordenar = false;
  final _dadosMaximos = 5;
  int _d4 = 0,
      _d6 = 0,
      _d8 = 0,
      _d10 = 0,
      _d12 = 0,
      _d20 = 0,
      _d100 = 0,
      _dadosTotales = 0;

  List<int> resultadosD4 = [];
  List<int> resultadosD6 = [];
  List<int> resultadosD8 = [];
  List<int> resultadosD10 = [];
  List<int> resultadosD12 = [];
  List<int> resultadosD20 = [];
  List<int> resultadosD100 = [];

  int get d4 => _d4;
  int get d6 => _d6;
  int get d8 => _d8;
  int get d10 => _d10;
  int get d12 => _d12;
  int get d20 => _d20;
  int get d100 => _d100;
  int get dadosTotales => _dadosTotales;
  bool get ordenar => _ordenar;
  int get dadoSeleccionado => _dadoSeleccionado;

  void cambiarOrdenar(){
    _ordenar = !_ordenar;
    notifyListeners();
  }

  void anadirD4() {
    if (_d4 < _dadosMaximos) {
      _d4++;
      _dadosTotales++;
    }
    notifyListeners();
  }

  void quitarD4() {
    if (_d4 > 0) {
      _d4--;
      _dadosTotales--;
    }
    notifyListeners();
  }

  void anadirD6() {
    if (_d6 < _dadosMaximos) {
      _d6++;
      _dadosTotales++;
    }
    notifyListeners();
  }

  void quitarD6() {
    if (_d6 > 0) {
      _d6--;
      _dadosTotales--;
    }
    notifyListeners();
  }

  void anadirD8() {
    if (_d8 < _dadosMaximos) {
      _d8++;
      _dadosTotales++;
    }
    notifyListeners();
  }

  void quitarD8() {
    if (_d8 > 0) {
      _d8--;
      _dadosTotales--;
    }
    notifyListeners();
  }

  void anadirD10() {
    if (_d10 < _dadosMaximos) {
      _d10++;
      _dadosTotales++;
    }
    notifyListeners();
  }

  void quitarD10() {
    if (_d10 > 0) {
      _d10--;
      _dadosTotales--;
    }
    notifyListeners();
  }

  void anadirD12() {
    if (_d12 < _dadosMaximos) {
      _d12++;
      _dadosTotales++;
    }
    notifyListeners();
  }

  void quitarD12() {
    if (_d12 > 0) {
      _d12--;
      _dadosTotales--;
    }
    notifyListeners();
  }

  void anadirD20() {
    if (_d20 < _dadosMaximos) {
      _d20++;
      _dadosTotales++;
    }
    notifyListeners();
  }

  void quitarD20() {
    if (_d20 > 0) {
      _d20--;
      _dadosTotales--;
    }
    notifyListeners();
  }

  void anadirD100() {
    if (_d100 < _dadosMaximos) {
      _d100++;
      _dadosTotales++;
    }
    notifyListeners();
  }

  void quitarD100() {
    if (_d100 > 0) {
      _d100--;
      _dadosTotales--;
    }
    notifyListeners();
  }

  void eliminarDados() {
    _d4 = 0;
    _d6 = 0;
    _d8 = 0;
    _d10 = 0;
    _d12 = 0;
    _d20 = 0;
    _d100 = 0;
    _dadosTotales = 0;
    notifyListeners();
  }

  void tirarD4s({bool ordenar = false}) {
    if (_d4 > 0) {
      for (int i = 0; i < _d4; i++) {
        resultadosD4.add(Random().nextInt(4) + 1);
      }
      if(ordenar){
        resultadosD4.sort();
      }
      notifyListeners();
    }
  }

  void tirarD6s({bool ordenar = false}) {
    if (_d6 > 0) {
      for (int i = 0; i < _d6; i++) {
        resultadosD6.add(Random().nextInt(6) + 1);
      }
      if(ordenar){
        resultadosD6.sort();
      }
      notifyListeners();
    }
  }

  void tirarD8s({bool ordenar = false}) {
    if (_d8 > 0) {
      for (int i = 0; i < _d8; i++) {
        resultadosD8.add(Random().nextInt(8) + 1);
      }
      if(ordenar){
        resultadosD8.sort();
      }
      notifyListeners();
    }
  }

  void tirarD10s({bool ordenar = false}) {
    if (_d10 > 0) {
      for (int i = 0; i < _d10; i++) {
        resultadosD10.add(Random().nextInt(10));
      }
      if(ordenar){
        resultadosD10.sort((a, b) {
        final va = a == 0 ? 10 : a;
        final vb = b == 0 ? 10 : b;
        return va.compareTo(vb);
      });
      }
      notifyListeners();
    }
  }

  void tirarD12s({bool ordenar = false}) {
    if (_d12 > 0) {
      for (int i = 0; i < _d12; i++) {
        resultadosD12.add(Random().nextInt(12) + 1);
      }
      if(ordenar){
        resultadosD12.sort();
      }
      notifyListeners();
    }
  }

  void tirarD20s({bool ordenar = false}) {
    if (_d20 > 0) {
      for (int i = 0; i < _d20; i++) {
        resultadosD20.add(Random().nextInt(20) + 1);
      }
      if(ordenar){
        resultadosD20.sort();
      }
      notifyListeners();
    }
  }

  void tirarD100s({bool ordenar = false}) {
    if (_d100 > 0) {
      for (int i = 0; i < _d100; i++) {
        resultadosD100.add(Random().nextInt(10) * 10);
      }
      if(ordenar){
        resultadosD100.sort();
      }
      notifyListeners();
    }
  }

  void seleccionarDado(int nuevoDado){
    _dadoSeleccionado = nuevoDado;
    notifyListeners();
  }

  void tirarUnDado() {
  final random = Random();

  switch (_dadoSeleccionado) {
    case 0:
      resultadoUnDado = random.nextInt(4) + 1;
      break;
    case 1:
      resultadoUnDado = random.nextInt(6) + 1;
      break;
    case 2:
      resultadoUnDado = random.nextInt(8) + 1;
      break;
    case 3:
      resultadoUnDado = random.nextInt(10);
      break;
    case 4:
      resultadoUnDado = random.nextInt(10) * 10;
      break;
    case 5:
      resultadoUnDado = random.nextInt(12) + 1;
      break;
    case 6:
      resultadoUnDado = random.nextInt(20) + 1;
      break;
  }

  notifyListeners();
}
}
