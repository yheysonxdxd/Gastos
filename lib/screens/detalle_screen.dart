import 'package:flutter/material.dart';
import '../models/gasto.dart';

class DetalleScreen extends StatelessWidget {
  final Gasto gasto;

  const DetalleScreen({required this.gasto});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Detalle")),
      body: Padding(
        padding: EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Nombre: ${gasto.nombre}"),
            Text("Categoría: ${gasto.categoria}"),
            Text("Monto: S/. ${gasto.monto}"),
            Text(
              "Descripción: ${gasto.descripcion.isEmpty ? "Sin descripción" : gasto.descripcion}",
            ),
            Text("Fecha: ${gasto.fechaRegistro}"),
          ],
        ),
      ),
    );
  }
}