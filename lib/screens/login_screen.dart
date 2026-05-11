import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_application_1/entities/producto.dart'; // ✅ Import correcto

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController prodController = TextEditingController();
  final TextEditingController descController = TextEditingController();
  final TextEditingController precioController = TextEditingController();

  // Un solo objeto con listas
  Product productos = Product(nombres: [], descripciones: [], precios: []);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Bienvenido")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: prodController,
              decoration: const InputDecoration(
                icon: Icon(Icons.shopping_cart),
                labelText: "Nombre",
              ),
            ),
            TextField(
              controller: descController,
              decoration: const InputDecoration(
                icon: Icon(Icons.description),
                labelText: "Descripción",
              ),
            ),
            TextField(
              controller: precioController,
              decoration: const InputDecoration(
                icon: Icon(Icons.attach_money),
                labelText: "Precio",
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                double? precio = double.tryParse(precioController.text);

                if (prodController.text.isEmpty ||
                    descController.text.isEmpty ||
                    precio == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Completa todos los campos correctamente"),
                    ),
                  );
                } else {
                  // Agregar a las listas
                  productos.nombres.add(prodController.text);
                  productos.descripciones.add(descController.text);
                  productos.precios.add(precio);

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Producto ingresado correctamente"),
                    ),
                  );

                  // Limpiar campos
                  prodController.clear();
                  descController.clear();
                  precioController.clear();
                }
              },
              child: const Text("Ingreso"),
            ),
            ElevatedButton(
              onPressed: () {
                // Pasar el objeto con todas las listas a la otra pantalla
                context.go("/home_screen", extra: productos);
              },
              child: const Text("Sig. pag"),
            ),
          ],
        ),
      ),
    );
  }
}
