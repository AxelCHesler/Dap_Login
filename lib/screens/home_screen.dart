import 'package:flutter/material.dart';
import 'package:flutter_application_1/entities/producto.dart';

class HomeScreen extends StatelessWidget {
  final Product productos; // 👈 Usa la clase correcta

  const HomeScreen({super.key, required this.productos});

  @override
  Widget build(BuildContext context) {
    // resultado = [barato, caro, promedio]
    final resultado = productos.analizarProductos();

    // Encontramos índices del más barato y más caro
    int indexBarato = productos.precios.indexOf(resultado[0]);
    int indexCaro = productos.precios.indexOf(resultado[1]);

    return Scaffold(
      appBar: AppBar(title: const Text("Detalle de Productos")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Producto más barato:\n"
              "Nombre: ${productos.nombres[indexBarato]}\n"
              "Descripción: ${productos.descripciones[indexBarato]}\n"
              "Precio: \$${productos.precios[indexBarato]}",
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),
            Text(
              "Producto más caro:\n"
              "Nombre: ${productos.nombres[indexCaro]}\n"
              "Descripción: ${productos.descripciones[indexCaro]}\n"
              "Precio: \$${productos.precios[indexCaro]}",
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),
            Text(
              "Promedio de precios: \$${resultado[2].toStringAsFixed(2)}",
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
