import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/gasto_provider.dart';
import 'registro_screen.dart';
import 'detalle_screen.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<GastoProvider>(context);
    final gastos = provider.gastos;

    return Scaffold(
      appBar: AppBar(title: Text("Mis Gastos")),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(10),
            child: Column(
              children: [
                Text("Total: S/. ${provider.totalGeneral}"),
              ],
            ),
          ),
          Expanded(
            child: gastos.isEmpty
                ? Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.money_off, size: 60),
                Text("No hay gastos registrados"),
              ],
            )
                : ListView.builder(
              itemCount: gastos.length,
              itemBuilder: (context, index) {
                final gasto = gastos[index];
                return ListTile(
                  title: Text(gasto.nombre),
                  subtitle: Text(gasto.categoria),
                  trailing: Text("S/. ${gasto.monto}"),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DetalleScreen(gasto: gasto),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => RegistroScreen()),
          );
        },
      ),
    );
  }
}