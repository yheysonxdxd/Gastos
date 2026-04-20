import 'package:flutter/material.dart';
import '../models/gasto.dart';

class GastoProvider extends ChangeNotifier {
  final List<Gasto> _gastos = [];

  List<Gasto> get gastos => _gastos;

  void agregarGasto(Gasto gasto) {
    _gastos.add(gasto);
    notifyListeners();
  }

  double get totalGeneral {
    return _gastos.fold(0, (sum, g) => sum + g.monto);
  }

  double totalPorCategoria(String categoria) {
    return _gastos
        .where((g) => g.categoria == categoria)
        .fold(0, (sum, g) => sum + g.monto);
  }
}