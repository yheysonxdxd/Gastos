import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/gasto.dart';
import '../providers/gasto_provider.dart';

class RegistroScreen extends StatefulWidget {
  @override
  _RegistroScreenState createState() => _RegistroScreenState();
}

class _RegistroScreenState extends State<RegistroScreen> {
  final _formKey = GlobalKey<FormState>();

  String nombre = '';
  String monto = '';
  String categoria = '';
  String descripcion = '';

  final categorias = [
    "Alimentacion",
    "Transporte",
    "Entretenimiento",
    "Salud",
    "Otros"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Nuevo Gasto")),
      body: Padding(
        padding: EdgeInsets.all(10),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                decoration: InputDecoration(labelText: "Nombre"),
                validator: (value) {
                  if (value == null || value.length < 3) {
                    return "Mínimo 3 caracteres";
                  }
                  return null;
                },
                onChanged: (value) => nombre = value,
              ),
              TextFormField(
                decoration: InputDecoration(labelText: "Monto"),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || double.tryParse(value) == null) {
                    return "Número inválido";
                  }
                  if (double.parse(value) <= 0) {
                    return "Mayor a 0";
                  }
                  return null;
                },
                onChanged: (value) => monto = value,
              ),
              DropdownButtonFormField(
                decoration: InputDecoration(labelText: "Categoría"),
                items: categorias
                    .map((c) =>
                    DropdownMenuItem(value: c, child: Text(c)))
                    .toList(),
                onChanged: (value) => categoria = value.toString(),
                validator: (value) =>
                value == null ? "Seleccione categoría" : null,
              ),
              TextFormField(
                decoration: InputDecoration(labelText: "Descripción"),
                onChanged: (value) => descripcion = value,
              ),
              SizedBox(height: 20),
              ElevatedButton(
                child: Text("Guardar"),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    final gasto = Gas to(
                      nombre: nombre,
                      monto: double.parse(monto),
                      categoria: categoria,
                      descripcion: descripcion,
                    );

                    Provider.of<GastoProvider>(context, listen: false)
                        .agregarGasto(gasto);

                    Navigator.pop(context);
                  }
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}